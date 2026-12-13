import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists explicit `noticeId -> isRead` overrides in [SharedPreferences] so
/// both mark-read and swipe-to-unread changes survive app restarts cleanly.
final class NoticeLocalStorage {
  NoticeLocalStorage(this._prefs);

  static const String storageKey = 'notice_101_read_overrides_v1';

  final SharedPreferences _prefs;

  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) return <String, bool>{};

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return <String, bool>{};

      final result = <String, bool>{};
      for (final entry in decoded.entries) {
        if (entry.value is bool) {
          result[entry.key] = entry.value as bool;
        }
      }
      return result;
    } on FormatException {
      return <String, bool>{};
    }
  }

  Future<void> saveReadFlag(String id, {required bool isRead}) async {
    final current = loadReadOverrides();
    current[id] = isRead;
    await _prefs.setString(storageKey, jsonEncode(current));
  }

  Future<void> saveReadFlags(Map<String, bool> flags) async {
    final current = loadReadOverrides()..addAll(flags);
    await _prefs.setString(storageKey, jsonEncode(current));
  }

  Future<void> clearOverrides() async {
    await _prefs.remove(storageKey);
  }
}
