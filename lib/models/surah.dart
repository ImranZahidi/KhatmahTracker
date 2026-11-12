import 'ayah.dart';

class Surah {
  final int number;
  final String name;
  final String englishName;
  final List<Ayah> ayahs;

  Surah({
    required this.number,
    required this.name,
    required this.englishName,
    required this.ayahs,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      ayahs: (json['ayahs'] as List)
          .map((a) => Ayah.fromJson(a))
          .toList(),
    );
  }
}