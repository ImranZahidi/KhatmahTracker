enum KhatmahEntryType {
  surah,
  juz,
}

class KhatmahEntry {
  // Unique ID for each reading record
  final String id;

  final KhatmahEntryType type;

  // Main Juz tracking fields
  final int juz;
  final String surah;
  final String completedOn;
  final String mode;
  final String note;

  // Retain old completed Juz data for compatibility
  final List<int> _legacyCompletedJuzNumbers;

  const KhatmahEntry({
    required this.id,
    this.type = KhatmahEntryType.juz,
    this.juz = 0,
    String? surah,
    String? surahRange,
    String? completedOn,
    String? mode,
    String? note,
    String? notes,
    List<int> completedJuzNumbers = const [],
  })  : surah = surah ?? surahRange ?? '',
        completedOn = completedOn ?? '',
        mode = mode ?? '',
        note = note ?? notes ?? '',
        _legacyCompletedJuzNumbers = completedJuzNumbers;

  // Each Juz record contributes its own Juz number.
  // Old records retain their original completed Juz list.
  List<int> get completedJuzNumbers {
    if (isJuzRecord && juz >= 1 && juz <= 30) {
      return [juz];
    }

    return _legacyCompletedJuzNumbers;
  }

  // Compatibility getters for existing screens
  String get surahRange => surah;
  String get notes => note;

  bool get isJuzRecord =>
      type == KhatmahEntryType.juz;

  // Convert object into JSON for local storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'juz': juz,
      'surah': surah,
      'completedOn': completedOn,
      'mode': mode,
      'note': note,
      'completedJuzNumbers': _legacyCompletedJuzNumbers,
    };
  }

  // Convert saved JSON back into a KhatmahEntry
  factory KhatmahEntry.fromJson(
    Map<String, dynamic> json,
  ) {
    final rawJuz = json['juz'];
    final juzNumber = rawJuz is int ? rawJuz : 0;

    final typeValue = json['type'] as String?;

    final entryType = KhatmahEntryType.values.firstWhere(
      (value) => value.name == typeValue,
      orElse: () => juzNumber > 0
          ? KhatmahEntryType.juz
          : KhatmahEntryType.surah,
    );

    final rawJuzList = json['completedJuzNumbers'];

    final oldJuzNumbers = rawJuzList is List
        ? rawJuzList.whereType<int>().toList()
        : <int>[];

    return KhatmahEntry(
      id: json['id'] as String? ?? '',
      type: entryType,
      juz: juzNumber,
      surah: json['surah'] as String? ??
          json['surahRange'] as String? ??
          '',
      completedOn: json['completedOn'] as String? ?? '',
      mode: json['mode'] as String? ?? '',
      note: json['note'] as String? ??
          json['notes'] as String? ??
          '',
      completedJuzNumbers: oldJuzNumbers,
    );
  }
}
