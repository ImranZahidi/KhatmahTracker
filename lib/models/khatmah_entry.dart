
enum KhatmahEntryType {
  surah,
  juz,
}

class KhatmahEntry {
  // Common fields
  final String id;
  final KhatmahEntryType type;

  // Surah tracking fields
  final String surahName;
  final int surahNumber;
  final String status;
  final DateTime? completionDate;
  final String notes;
  final List<int> completedJuzNumbers;

  // Juz completion fields
  final int? juz;
  final String? surahRange;
  final String? completedOn;
  final String? mode;

  const KhatmahEntry({
    required this.id,
    required this.surahName,
    required this.surahNumber,
    required this.status,
    this.type = KhatmahEntryType.surah,
    this.completionDate,
    this.notes = '',
    this.completedJuzNumbers = const [],
    this.juz,
    this.surahRange,
    this.completedOn,
    this.mode,
  });

  // Identify the record type
  bool get isSurahRecord =>
      type == KhatmahEntryType.surah;

  bool get isJuzRecord =>
      type == KhatmahEntryType.juz;

  // Convert object into JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'surahName': surahName,
      'surahNumber': surahNumber,
      'status': status,
      'completionDate': completionDate?.toIso8601String(),
      'notes': notes,
      'completedJuzNumbers': completedJuzNumbers,
      'juz': juz,
      'surahRange': surahRange,
      'completedOn': completedOn,
      'mode': mode,
    };
  }

  // Convert JSON back into an object
  factory KhatmahEntry.fromJson(
    Map<String, dynamic> json,
  ) {
    final typeValue = json['type'] as String?;

    final entryType = KhatmahEntryType.values.firstWhere(
      (value) => value.name == typeValue,
      orElse: () => KhatmahEntryType.surah,
    );

    return KhatmahEntry(
      id: json['id'] as String? ?? '',
      type: entryType,
      surahName: json['surahName'] as String? ?? '',
      surahNumber: json['surahNumber'] as int? ?? 0,
      status: json['status'] as String? ?? 'Not Started',

      completionDate: json['completionDate'] == null
          ? null
          : DateTime.parse(
              json['completionDate'] as String,
            ),

      notes: json['notes'] as String? ?? '',

      completedJuzNumbers: List<int>.from(
        json['completedJuzNumbers'] ?? const [],
      ),

      juz: json['juz'] as int?,
      surahRange: json['surahRange'] as String?,
      completedOn: json['completedOn'] as String?,
      mode: json['mode'] as String?,
    );
  }
}
