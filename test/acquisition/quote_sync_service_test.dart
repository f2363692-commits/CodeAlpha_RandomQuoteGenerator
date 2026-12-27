import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:quotely/core/database/app_database.dart';
import 'package:quotely/features/quotes/acquisition/online_quote_adapters.dart';
import 'package:quotely/features/quotes/acquisition/quote_source_adapter.dart';
import 'package:quotely/features/quotes/acquisition/quote_sync_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FailingAdapter implements QuoteSourceAdapter {
  @override
  String get sourceId => 'failing_adapter';

  @override
  String get displayName => 'Failing Adapter';

  @override
  QuoteAcquisitionKind get kind => QuoteAcquisitionKind.onlineApi;

  @override
  List<String> get supportedLanguages => const ['en'];

  @override
  Future<List<AcquiredQuoteRecord>> fetchQuotes({int limit = 5}) async {
    throw Exception('Simulated offline timeout');
  }
}

void main() {
  test('Online adapters parse live-format JSON responses accurately', () async {
    final mockClient = MockClient((req) async {
      final url = req.url.toString();
      if (url.contains('dummyjson.com')) {
        return http.Response(
          jsonEncode([
            {
              'id': 1,
              'quote': 'Knowledge is power when practiced with humility.',
              'author': 'Francis Bacon',
            },
          ]),
          200,
        );
      }
      if (url.contains('stoic.tekloon.net')) {
        return http.Response(
          jsonEncode({
            'data': {
              'author': 'Seneca',
              'quote': 'We suffer more often in imagination than in reality.',
            },
          }),
          200,
        );
      }
      if (url.contains('favqs.com')) {
        return http.Response(
          jsonEncode({
            'qotd_date': '2026-12-12T00:00:00Z',
            'quote': {
              'body': 'Courage is found in unlikely places.',
              'author': 'J.R.R. Tolkien',
              'url': 'https://favqs.com/quotes/tolkien',
            },
          }),
          200,
        );
      }
      if (url.contains('hindi-quotes.vercel.app')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'type': 'success',
              'quote': 'सफलता परिश्रम से ही मिलती है।',
            }),
          ),
          200,
          headers: const {'content-type': 'application/json; charset=utf-8'},
        );
      }
      if (url.contains('recite.onrender.com')) {
        return http.Response(
          jsonEncode({
            'quote': 'To be yourself in a world that tries to change you.',
            'author': 'Oscar Wilde',
            'book': 'De Profundis',
          }),
          200,
        );
      }
      if (url.contains('poetrydb.org')) {
        return http.Response.bytes(
          utf8.encode(
            jsonEncode([
              {
                'title': 'Ozymandias',
                'author': 'Percy Bysshe Shelley',
                'lines': [
                  'I met a traveller from an antique land,',
                  'Who said—"Two vast and trunkless legs of stone',
                ],
              },
            ]),
          ),
          200,
          headers: const {'content-type': 'application/json; charset=utf-8'},
        );
      }
      return http.Response('Not found', 404);
    });

    final dummy = await DummyJsonQuoteAdapter(
      client: mockClient,
    ).fetchQuotes(limit: 1);
    final stoic = await StoicQuoteAdapter(
      client: mockClient,
    ).fetchQuotes(limit: 1);
    final favqs = await FavQsQotdAdapter(client: mockClient).fetchQuotes();
    final hindi = await HindiQuotesApiAdapter(
      client: mockClient,
    ).fetchQuotes(limit: 1);
    final recite = await ReciteBookQuoteAdapter(
      client: mockClient,
    ).fetchQuotes(limit: 1);
    final poetry = await PoetryDbQuoteAdapter(
      client: mockClient,
    ).fetchQuotes(limit: 1);

    expect(dummy.single.authorName, 'Francis Bacon');
    expect(stoic.single.authorName, 'Seneca');
    expect(favqs.single.sourceUrl, 'https://favqs.com/quotes/tolkien');
    expect(hindi.single.originalLanguage, 'hi');
    expect(hindi.single.attributionStatus, 'unverified');
    expect(recite.single.sourceName, 'Recite API — De Profundis');
    expect(poetry.single.attributionStatus, 'verified');
  });

  test('StoicQuoteAdapter skips dirty single-char author metadata', () async {
    final dirtyClient = MockClient((_) async {
      return http.Response(
        jsonEncode({
          'data': {'author': 'n', 'quote': 'Some dirty quote text.'},
        }),
        200,
      );
    });
    final items = await StoicQuoteAdapter(
      client: dirtyClient,
    ).fetchQuotes(limit: 1);
    expect(items, isEmpty);
  });

  test('CsvQuoteDatasetParser parses quoted commas and escaped quotes', () {
    const csv =
        'quote,author,lang\n'
        '"He who has a ""why"" to live, can bear almost any how.",Friedrich Nietzsche,en\n';
    final rows = CsvQuoteDatasetParser.parseRows(csv);
    expect(rows, hasLength(2));
    expect(rows[1][0], 'He who has a "why" to live, can bear almost any how.');
    expect(rows[1][1], 'Friedrich Nietzsche');
  });

  test(
    'QuoteSyncService persists new quotes to SQLite+FTS5, deduplicates, and retains partial success',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);

      final mockClient = MockClient((req) async {
        if (req.url.toString().contains('dummyjson.com')) {
          return http.Response(
            jsonEncode([
              {
                'id': 901,
                'quote': 'Unique hybrid sync quote for offline verification.',
                'author': 'Test Author',
              },
            ]),
            200,
          );
        }
        return http.Response('error', 500);
      });

      final service = QuoteSyncService(
        db: db,
        prefs: prefs,
        adapters: [
          DummyJsonQuoteAdapter(client: mockClient),
          _FailingAdapter(),
        ],
      );

      final first = await service.syncAll(limitPerAdapter: 1);
      expect(first.insertedCount, 1);
      expect(first.succeededSources, ['api_dummyjson_quotes']);
      expect(first.failedSources.containsKey('failing_adapter'), isTrue);
      expect(service.lastSyncAt, isNotNull);

      // Searchable immediately via offline FTS5
      final hits = await db.searchQuotesAdvanced(
        rawQuery: 'hybrid sync verification',
        languageCode: 'en',
      );
      expect(hits, hasLength(1));

      // Second sync skips duplicate
      final second = await service.syncAll(limitPerAdapter: 1);
      expect(second.insertedCount, 0);
      expect(second.skippedDuplicateCount, 1);
    },
  );
}
