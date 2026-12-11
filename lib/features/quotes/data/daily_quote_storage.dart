import 'package:shared_preferences/shared_preferences.dart';

/// Persisted daily quote record (`localDate` + `quoteId`).
class DailyQuoteRecord {
  const DailyQuoteRecord({required this.localDate, required this.quoteId});

  final String localDate;
  final int quoteId;
}

/// Storage contract for Daily Quote persistence across restarts.
abstract class DailyQuoteStorage {
  DailyQuoteRecord? read();
  Future<void> write(DailyQuoteRecord record);
  Future<void> clear();
}

/// SharedPreferences implementation persisting `localDate` (`YYYY-MM-DD`) and
/// `quoteId` locally.
class SharedPreferencesDailyQuoteStorage implements DailyQuoteStorage {
  SharedPreferencesDailyQuoteStorage(this._prefs);

  final SharedPreferences _prefs;

  static const String _keyLocalDate = 'quotely_daily_quote_local_date';
  static const String _keyQuoteId = 'quotely_daily_quote_id';

  @override
  DailyQuoteRecord? read() {
    final date = _prefs.getString(_keyLocalDate);
    final quoteId = _prefs.getInt(_keyQuoteId);
    if (date == null || date.isEmpty || quoteId == null) return null;
    return DailyQuoteRecord(localDate: date, quoteId: quoteId);
  }

  @override
  Future<void> write(DailyQuoteRecord record) async {
    await _prefs.setString(_keyLocalDate, record.localDate);
    await _prefs.setInt(_keyQuoteId, record.quoteId);
  }

  @override
  Future<void> clear() async {
    await _prefs.remove(_keyLocalDate);
    await _prefs.remove(_keyQuoteId);
  }
}
