
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/sample_juz_entries.dart';
import '../models/khatmah_entry.dart';

class EntryStorage {

  // New storage key for Juz-based records
  static const String _key = 'khatmah_juz_entries_v2';

  // Sort records by completion date (newest first)
  void _sortNewestFirst(List<KhatmahEntry> entries) {
    entries.sort(
      (a, b) => b.completedOn.compareTo(a.completedOn),
    );
  }

  // LOAD records from phone storage
  Future<List<KhatmahEntry>> load() async {

    final prefs = await SharedPreferences.getInstance();

    final raw = prefs.getString(_key);

    // If no saved data exists, insert sample records
    if (raw == null || raw.isEmpty) {

      final initial = List<KhatmahEntry>.of(
        sampleJuzEntries,
      );

      _sortNewestFirst(initial);

      await save(initial);

      return initial;
    }

    // Convert JSON text into a list
    final List<dynamic> decoded =
        jsonDecode(raw) as List<dynamic>;

    final entries = decoded
        .map(
          (item) => KhatmahEntry.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();

    // Always display newest records first
    _sortNewestFirst(entries);

    return entries;
  }

  // SAVE updated records to phone storage
  Future<void> save(List<KhatmahEntry> entries) async {

    final prefs = await SharedPreferences.getInstance();

    // Sort a copy before saving
    final sortedEntries = List<KhatmahEntry>.of(entries);

    _sortNewestFirst(sortedEntries);

    // Convert objects into JSON
    final encoded = jsonEncode(
      sortedEntries.map((entry) => entry.toJson()).toList(),
    );

    await prefs.setString(_key, encoded);
  }
}
