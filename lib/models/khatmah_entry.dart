
enum KhatmahEntryType {
  surah,
  juz,
}

class KhatmahEntry {
  // Unique ID for each reading record
  final String id;

  final KhatmahEntryType type;

  // MAIN JUZ TRACKING FIELDS (from the Markdown)
  final int juz;
  final String surah;
  final String completedOn;
  final String mode;
  final String note;

  // Temporary compatibility fields for existing screens
  final String surahName;
  final int surahNumber;
  final String status;

  final DateTime? _legacyCompletionDate;
  final List<int> _legacyCompletedJuzNumbers;

  const KhatmahEntry({
    required this.id,
    this.type = KhatmahEntryType.surah,

    this.juz = 0,
    String? surah,
    String? surahRange,
    String? completedOn,
    String? mode,
    String? note,
    String? notes,

    this.surahName = '',
    this.surahNumber = 0,
    this.status = 'Not Started',

    DateTime? completionDate,
    List<int> completedJuzNumbers = const [],
  })  : surah = surah ?? surahRange ?? '',
        completedOn = completedOn ?? '',
        mode = mode ?? '',
        note = note ?? notes ?? '',
        _legacyCompletionDate = completionDate,
        _legacyCompletedJuzNumbers = completedJuzNumbers;

  // Get completion date from the Juz date or old Surah date
  DateTime? get completionDate {
    if (_legacyCompletionDate != null) {
      return _legacyCompletionDate;
    }

    if (completedOn.isEmpty) {
      return null;
    }

    return DateTime.tryParse(completedOn);
  }

  // Each Juz record contributes its own Juz number.
  // Old Surah records retain their original completed Juz list.
  List<int> get completedJuzNumbers {
    if (isJuzRecord && juz >= 1 && juz <= 30) {
      return [juz];
    }

    return _legacyCompletedJuzNumbers;
  }

  // Compatibility getters for existing screens
  String get surahRange => surah;
  String get notes => note;

  bool get isSurahRecord =>
      type == KhatmahEntryType.surah;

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

      // Retain old fields while the screens are being converted
      'surahName': surahName,
      'surahNumber': surahNumber,
      'status': status,
      'completionDate':
          _legacyCompletionDate?.toIso8601String(),
      'completedJuzNumbers':
          _legacyCompletedJuzNumbers,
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

    final rawDate = json['completionDate'];

    final oldCompletionDate = rawDate is String
        ? DateTime.tryParse(rawDate)
        : null;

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

      completedOn:
          json['completedOn'] as String? ?? '',

      mode: json['mode'] as String? ?? '',

      note: json['note'] as String? ??
          json['notes'] as String? ??
          '',

      surahName: json['surahName'] as String? ??
          (entryType == KhatmahEntryType.juz &&
                  juzNumber > 0
              ? 'Juz $juzNumber'
              : ''),

      surahNumber:
          json['surahNumber'] as int? ??
              (entryType == KhatmahEntryType.juz
                  ? juzNumber
                  : 0),

      status: json['status'] as String? ??
          (entryType == KhatmahEntryType.juz
              ? 'Completed'
              : 'Not Started'),

      completionDate: oldCompletionDate,

      completedJuzNumbers: oldJuzNumbers,
    );
  }
}
