
import '../models/khatmah_entry.dart';

final List<KhatmahEntry> sampleJuzEntries = [
  KhatmahEntry(
    id: 'juz-1',
    type: KhatmahEntryType.juz,
    surahName: 'Juz 1',
    surahNumber: 0,
    status: 'Completed',
    juz: 1,
    surahRange: 'Al-Fatihah → Al-Baqarah 1–141',
    completedOn: '2026-11-25',
    mode: 'Tilawah',
    notes: 'after Subuh',
  ),

  KhatmahEntry(
    id: 'juz-2',
    type: KhatmahEntryType.juz,
    surahName: 'Juz 2',
    surahNumber: 0,
    status: 'Completed',
    juz: 2,
    surahRange: 'Al-Baqarah 142–252',
    completedOn: '2026-11-28',
    mode: 'Tilawah',
  ),

  KhatmahEntry(
    id: 'juz-3',
    type: KhatmahEntryType.juz,
    surahName: 'Juz 3',
    surahNumber: 0,
    status: 'Completed',
    juz: 3,
    surahRange: "Al-Baqarah 253 → Ali 'Imran 92",
    completedOn: '2026-12-02',
    mode: 'Tilawah',
    notes: 'hardest so far',
  ),

  KhatmahEntry(
    id: 'juz-4',
    type: KhatmahEntryType.juz,
    surahName: 'Juz 4',
    surahNumber: 0,
    status: 'Completed',
    juz: 4,
    surahRange: "Ali 'Imran 93 → An-Nisa 23",
    completedOn: '2026-12-05',
    mode: 'Tilawah',
  ),

  KhatmahEntry(
    id: 'juz-5',
    type: KhatmahEntryType.juz,
    surahName: 'Juz 5',
    surahNumber: 0,
    status: 'Completed',
    juz: 5,
    surahRange: "An-Nisa 24 → Al-Ma'idah 82",
    completedOn: '2026-12-08',
    mode: 'Hifz',
    notes: 'with mushaf',
  ),
];
