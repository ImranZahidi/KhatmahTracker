
import '../models/khatmah_entry.dart';

final List<KhatmahEntry> sampleSurahs = [
  KhatmahEntry(
    id: '1',
    surahName: 'Al-Fatihah',
    surahNumber: 1,
    status: 'Completed',
    completionDate: DateTime(2026, 11, 20),
    notes: 'Completed morning reading.',
    completedJuzNumbers: [1],
  ),

  KhatmahEntry(
    id: '2',
    surahName: 'Al-Baqarah',
    surahNumber: 2,
    status: 'In Progress',
    notes: 'Continue reading from the previous page.',
    completedJuzNumbers: [2],
  ),

  KhatmahEntry(
    id: '3',
    surahName: 'Ali Imran',
    surahNumber: 3,
    status: 'Not Started',
  ),

  KhatmahEntry(
    id: '4',
    surahName: 'An-Nisa',
    surahNumber: 4,
    status: 'In Progress',
    notes: 'Reading before sleeping.',
  ),

  KhatmahEntry(
    id: '5',
    surahName: 'Al-Maidah',
    surahNumber: 5,
    status: 'Not Started',
  ),

  KhatmahEntry(
    id: '6',
    surahName: 'Al-Anam',
    surahNumber: 6,
    status: 'Completed',
    completionDate: DateTime(2026, 11, 22),
    completedJuzNumbers: [3],
  ),

  KhatmahEntry(
    id: '7',
    surahName: 'Al-Araf',
    surahNumber: 7,
    status: 'Not Started',
  ),

  KhatmahEntry(
    id: '8',
    surahName: 'Al-Anfal',
    surahNumber: 8,
    status: 'In Progress',
  ),

  KhatmahEntry(
    id: '9',
    surahName: 'At-Tawbah',
    surahNumber: 9,
    status: 'Not Started',
  ),

  KhatmahEntry(
    id: '10',
    surahName: 'Yunus',
    surahNumber: 10,
    status: 'Completed',
    completionDate: DateTime(2026, 11, 25),
    completedJuzNumbers: [4],
  ),

  KhatmahEntry(
    id: '11',
    surahName: 'Hud',
    surahNumber: 11,
    status: 'In Progress',
  ),

  KhatmahEntry(
    id: '12',
    surahName: 'Yusuf',
    surahNumber: 12,
    status: 'Not Started',
  ),
];