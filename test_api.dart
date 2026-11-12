import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> fetchQuran() async {
  final response = await http.get(
    Uri.parse('https://api.alquran.cloud/v1/quran'),
    headers: {'Accept-Encoding': ''},
  );

  if (response.statusCode == 200) {
    final jsonData = jsonDecode(response.body);
    final firstSurah = jsonData['data']['surahs'][0];
    print('Status: ${jsonData['status']}'); // OK
    print('Surah 1: ${firstSurah['englishName']}'); // Al-Faatiha
    print('First Ayah: ${firstSurah['ayahs'][0]['text']}');
  } else {
    print('Request failed with status: ${response.statusCode}');
  }
}

void main() async {
  await fetchQuran();
}
