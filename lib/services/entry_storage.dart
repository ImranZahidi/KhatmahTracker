import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/sample_juz_entries.dart';
import '../models/khatmah_entry.dart';

class EntryStorage {
  static const String _key = 'khatmah_entries_v1';

  /// Loads saved entries from phone storage.
  /// Seeds sampleJuzEntries on first launch if nothing is saved yet.
  Future<List<KhatmahEntry>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);

    if (raw == null || raw.isEmpty) {
      final initial = List<KhatmahEntry>.of(sampleJuzEntries);
      await save(initial);
      return initial;
    }

    final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => KhatmahEntry.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// Saves the updated list of entries to phone storage.
  Future<void> save(List<KhatmahEntry> entries) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(entries.map((e) => e.toJson()).toList());
    await prefs.setString(_key, encoded);
  }
}