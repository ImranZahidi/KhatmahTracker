import 'package:flutter/material.dart';

import '../data/sample_surahs.dart';
import '../models/khatmah_entry.dart';
import '../widgets/progress_header.dart';
import '../widgets/surah_card.dart';
import 'surah_details_screen.dart';
import 'add_edit_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  late List<KhatmahEntry> _surahs;
  String _search = ''; // what the user typed in the search box
  String _status = 'All'; // which chip is selected
  static const _statuses = ['All', 'Completed', 'In Progress', 'Not Started'];

  @override
  void initState() {
    super.initState();
    _surahs = List.of(sampleSurahs); // our own copy, safe to change
  }

  @override
  Widget build(BuildContext context) {
    // count each juz' only once, even if two surahs list the same juz'
    final List<int> doneJuz = [];
    for (final s in _surahs) {
      for (final j in s.completedJuzNumbers) {
        if (!doneJuz.contains(j)) {
          doneJuz.add(j);
        }
      }
    }

    // keep only the surahs that match the chip AND the search text
    final shown = _surahs
        .where((s) => _status == 'All' || s.status == _status)
        .where((s) =>
            s.surahName.toLowerCase().contains(_search.toLowerCase()) ||
            s.notes.toLowerCase().contains(_search.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Khatmah Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final newEntry = await Navigator.push<KhatmahEntry>(
                context,
                MaterialPageRoute(builder: (_) => const AddEditScreen()),
              );
              if (newEntry != null) {
                setState(() => _surahs.add(newEntry));
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About',
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('About — coming soon')),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          ProgressHeader(count: doneJuz.length),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search surah or notes',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: Row(
              children: _statuses
                  .map((st) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: FilterChip(
                          label: Text(st),
                          selected: _status == st,
                          onSelected: (_) => setState(() => _status = st),
                        ),
                      ))
                  .toList(),
            ),
          ),
          Expanded(
            child: shown.isEmpty
                ? const Center(child: Text('No surah found'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                    itemCount: shown.length,
                    itemBuilder: (context, index) {
                      final surah = shown[index];
                      return SurahCard(
                        surah: surah,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SurahDetailsScreen(surah: surah),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
