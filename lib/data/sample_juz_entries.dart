
import '../models/khatmah_entry.dart';

const List<KhatmahEntry> sampleJuzEntries = [

  // JUZ 1
  KhatmahEntry(
    id: 'juz-1',
    type: KhatmahEntryType.juz,
    juz: 1,
    surah: 'Al-Fatihah → Al-Baqarah 1–141',
    completedOn: '2026-11-25',
    mode: 'Tilawah',
    note: 'after Subuh',
  ),

  // JUZ 2
  KhatmahEntry(
    id: 'juz-2',
    type: KhatmahEntryType.juz,
    juz: 2,
    surah: 'Al-Baqarah 142–252',
    completedOn: '2026-11-28',
    mode: 'Tilawah',
  ),

  // JUZ 3
  KhatmahEntry(
    id: 'juz-3',
    type: KhatmahEntryType.juz,
    juz: 3,
    surah: "Al-Baqarah 253 → Ali 'Imran 92",
    completedOn: '2026-12-02',
    mode: 'Tilawah',
    note: 'hardest so far',
  ),

  // JUZ 4
  KhatmahEntry(
    id: 'juz-4',
    type: KhatmahEntryType.juz,
    juz: 4,
    surah: "Ali 'Imran 93 → An-Nisa 23",
    completedOn: '2026-12-05',
    mode: 'Tilawah',
  ),

  // JUZ 5
  KhatmahEntry(
    id: 'juz-5',
    type: KhatmahEntryType.juz,
    juz: 5,
    surah: "An-Nisa 24 → Al-Ma'idah 82",
    completedOn: '2026-12-08',
    mode: 'Hifz',
    note: 'with mushaf',
  ),
];
