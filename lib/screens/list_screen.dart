import 'package:flutter/material.dart';

import '../models/khatmah_entry.dart';
import '../widgets/progress_header.dart';
import '../widgets/surah_card.dart';
import 'surah_details_screen.dart';
import 'add_edit_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({
    super.key,
    required this.entries,
    required this.onChanged,
  });

  final List<KhatmahEntry> entries; // the ONE list, owned by the Shell
  final void Function(List<KhatmahEntry> newList) onChanged; // tell the Shell

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  String _search = ''; // what the user typed in the search box
  String _status = 'All'; // which chip is selected
  static const _statuses = ['All', 'Completed', 'In Progress', 'Not Started'];

  // ADD: open the empty form, add what comes back
  Future<void> _add() async {
    final newEntry = await Navigator.push<KhatmahEntry>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditScreen()),
    );
    if (newEntry == null) return; // user pressed back

    final newList = List.of(widget.entries);
    newList.add(newEntry);
    widget.onChanged(newList);
  }

  // DELETE: remove this entry, then close the details page
  void _delete(KhatmahEntry surah) {
    final newList = widget.entries.where((e) => e.id != surah.id).toList();
    widget.onChanged(newList);
    Navigator.pop(context); // back to the list
  }

  // EDIT: open the form filled in, swap the old entry for the new one
  Future<void> _edit(KhatmahEntry surah) async {
    final updated = await Navigator.push<KhatmahEntry>(
      context,
      MaterialPageRoute(builder: (_) => AddEditScreen(existingEntry: surah)),
    );
    if (updated == null) return; // user pressed back

    final newList = widget.entries
        .map((e) => e.id == updated.id ? updated : e)
        .toList();
    widget.onChanged(newList);

    if (!mounted) return;
    Navigator.pop(context); // close the old details page, back to the list
  }

  void _openDetails(KhatmahEntry surah) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SurahDetailsScreen(
          surah: surah,
          onDelete: () => _delete(surah),
          onEdit: () => _edit(surah),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // count each juz' only once, even if two surahs list the same juz'
    final List<int> doneJuz = [];
    for (final s in widget.entries) {
      for (final j in s.completedJuzNumbers) {
        if (!doneJuz.contains(j)) {
          doneJuz.add(j);
        }
      }
    }

    // keep only the surahs that match the chip AND the search text
    final shown = widget.entries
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
            tooltip: 'Add reading',
            onPressed: _add,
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
                        onTap: () => _openDetails(surah),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
