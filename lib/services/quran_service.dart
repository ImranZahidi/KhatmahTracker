import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/surah.dart';

class QuranService {
  Future<List<Surah>> loadQuran() async {

    final String response =
        await rootBundle.loadString('assets/data/quran.json');

    final Map<String, dynamic> data =
        jsonDecode(response);

    final List surahList = data['data']['surahs'];

    return surahList
        .map((surah) => Surah.fromJson(surah))
        .toList();
  }
}