import 'dart:math';

import 'package:quotely/features/islamic_library/data/islamic_library_repository.dart';
import 'package:quotely/features/islamic_library/domain/islamic_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Deterministic local-day persistence and non-repeating random selection
/// for verified `Ayah + Tafsir` pairs.
class AyahTafsirSelectionService {
  AyahTafsirSelectionService({
    required IslamicLibraryRepository repository,
    required SharedPreferences prefs,
    Random? random,
    DateTime Function()? clock,
  }) : _repository = repository,
       _prefs = prefs,
       _random = random ?? Random(),
       _clock = clock ?? DateTime.now;

  static const String _keyDailyDate = 'quotely_daily_ayah_tafsir_date';
  static const String _keyDailyVerseId = 'quotely_daily_ayah_tafsir_verse_id';

  final IslamicLibraryRepository _repository;
  final SharedPreferences _prefs;
  final Random _random;
  final DateTime Function() _clock;

  String _localDateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Returns a stable Daily Ayah + Tafsir pair for the current local calendar
  /// day, choosing strictly from verified pairs in `islamic_library.db`.
  Future<AyahWithTafsirPair?> getDailyAyahWithTafsir() async {
    final todayKey = _localDateKey(_clock());
    final savedDate = _prefs.getString(_keyDailyDate);
    final savedVerseId = _prefs.getInt(_keyDailyVerseId);

    if (savedDate == todayKey && savedVerseId != null) {
      final exact = await _repository.getAllVerifiedAyahWithTafsirPairs(
        onlyVerseIds: [savedVerseId],
        limit: 1,
      );
      if (exact.isNotEmpty) return exact.first;
    }

    final pairs = await _repository.getAllVerifiedAyahWithTafsirPairs();
    if (pairs.isEmpty) return null;

    // Deterministic day index so a new calendar day picks a fresh verified pair.
    final now = _clock();
    final daySeed = now.year * 10000 + now.month * 100 + now.day;
    var candidate = pairs[daySeed % pairs.length];
    if (savedVerseId != null &&
        candidate.verse.id == savedVerseId &&
        pairs.length > 1) {
      candidate = pairs[(daySeed + 1) % pairs.length];
    }

    await _prefs.setString(_keyDailyDate, todayKey);
    await _prefs.setInt(_keyDailyVerseId, candidate.verse.id);
    return candidate;
  }

  /// Picks another verified Ayah + Tafsir pair as an atomic unit, preventing
  /// immediate repetition of [excludeVerseId] whenever alternatives exist.
  Future<AyahWithTafsirPair?> pickAnotherAyahWithTafsir({
    int? excludeVerseId,
    int? surahId,
  }) async {
    final pairs = await _repository.getAllVerifiedAyahWithTafsirPairs(
      surahId: surahId,
    );
    if (pairs.isEmpty) return null;
    if (pairs.length == 1) return pairs.first;

    final candidates = excludeVerseId == null
        ? pairs
        : pairs.where((p) => p.verse.id != excludeVerseId).toList();
    final pool = candidates.isEmpty ? pairs : candidates;
    return pool[_random.nextInt(pool.length)];
  }
}
