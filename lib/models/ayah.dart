class Ayah {
  final int numberInSurah;
  final int juz;
  final String text;

  Ayah({
    required this.numberInSurah,
    required this.juz,
    required this.text,
  });

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      numberInSurah: json['numberInSurah'],
      juz: json['juz'],
      text: json['text'],
    );
  }
}