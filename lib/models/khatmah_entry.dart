
class KhatmahEntry {
  final String id;
  final String surahName;
  final int surahNumber;
  final String status;
  final DateTime? completionDate;
  final String notes;
  final List<int> completedJuzNumbers;

  const KhatmahEntry({
    required this.id,
    required this.surahName,
    required this.surahNumber,
    required this.status,
    this.completionDate,
    this.notes = '',
    this.completedJuzNumbers = const [],
  });

  // Convert object into JSON for future local storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'surahName': surahName,
      'surahNumber': surahNumber,
      'status': status,
      'completionDate': completionDate?.toIso8601String(),
      'notes': notes,
      'completedJuzNumbers': completedJuzNumbers,
    };
  }

  // Convert JSON back into an object
  factory KhatmahEntry.fromJson(Map<String, dynamic> json) {
    return KhatmahEntry(
      id: json['id'],
      surahName: json['surahName'],
      surahNumber: json['surahNumber'],
      status: json['status'],
      completionDate: json['completionDate'] == null
          ? null
          : DateTime.parse(json['completionDate']),
      notes: json['notes'] ?? '',
      completedJuzNumbers:
          List<int>.from(json['completedJuzNumbers'] ?? []),
    );
  }
}