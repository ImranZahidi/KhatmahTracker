import 'package:flutter/material.dart';
import '../models/khatmah_entry.dart';
import '../widgets/progress_header.dart';
import '../widgets/juz_card.dart';
import 'add_edit_screen.dart';
import 'juz_details_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({
    super.key,
    required this.entries,
    required this.onChanged,
  });

  final List<KhatmahEntry> entries;

  final void Function(List<KhatmahEntry> newList) onChanged;

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {

  // Search input
  String _search = '';

  // Selected reading mode
  String _selectedMode = 'All';

  // Available reading modes
  static const List<String> _modes = [
    'All',
    'Tilawah',
    'Hifz',
  ];

  Future<void> _add() async {

    final newEntry = await Navigator.push<KhatmahEntry>(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditScreen(
          existingEntries: widget.entries,
        ),
      ),
    );

    if (!mounted || newEntry == null) {
      return;
    }

    // Create a new list containing the existing records
    final updatedList = List<KhatmahEntry>.of(
      widget.entries,
    );

    // Add the new Juz record
    updatedList.add(newEntry);

    // Send the updated list to ShellScreen
    widget.onChanged(updatedList);
  }

  // EDIT EXISTING JUZ RECORD
  Future<void> _edit(KhatmahEntry entry) async {

    final updated = await Navigator.push<KhatmahEntry>(
      context,

      MaterialPageRoute(
        builder: (_) => AddEditScreen(
          existingEntry: entry,
          existingEntries: widget.entries,
        ),
      ),
    );

    // User cancelled editing
    if (!mounted || updated == null) {
      return;
    }

    // Replace the old record with the updated record
    final updatedList = widget.entries
        .map(
          (e) => e.id == updated.id ? updated : e,
        )
        .toList();

    // Update ShellScreen and save data
    widget.onChanged(updatedList);

    // Return to Juz List
    Navigator.pop(context);
  }

  // DELETE JUZ RECORD WITH CONFIRMATION
  Future<void> _confirmDelete(KhatmahEntry entry) async {

    final confirmed = await showDialog<bool>(
      context: context,

      builder: (dialogContext) {

        return AlertDialog(

          title: const Text('Delete Juz Record?'),

          content: Text(
            'Are you sure you want to delete Juz ${entry.juz}? '
            'This action cannot be undone.',
          ),

          actions: [

            // CANCEL BUTTON
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },

              child: const Text('Cancel'),
            ),

            // CONFIRM DELETE BUTTON
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),

              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    // Stop if user cancels
    if (confirmed != true || !mounted) {
      return;
    }

    // Remove the selected Juz
    final updatedList = widget.entries
      .where((e) => e.id != entry.id)
      .toList();

    // Update the application and storage
    widget.onChanged(updatedList);

    // Close the Details Screen
    Navigator.pop(context);
  }
  
  // OPEN JUZ DETAILS SCREEN
  void _openDetails(KhatmahEntry entry) {

    Navigator.push(
      context,

      MaterialPageRoute(
        builder: (_) => JuzDetailsScreen(

          entry: entry,

          // Connect Edit button
          onEdit: () {
            _edit(entry);
          },

          // Connect Delete button
          onDelete: () {
            _confirmDelete(entry);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    // Get valid Juz records only
    final juzEntries = widget.entries
        .where(
          (entry) =>
              entry.isJuzRecord &&
              entry.juz >= 1 &&
              entry.juz <= 30,
        )
        .toList();

    // Sort newest completion date first
    juzEntries.sort(
      (a, b) => b.completedOn.compareTo(a.completedOn),
    );

    // Count unique completed Juz
    final completedJuzCount = juzEntries
        .map((entry) => entry.juz)
        .toSet()
        .length;

    // Search and mode filtering
    final query = _search.trim().toLowerCase();

    final shownEntries = juzEntries.where((entry) {

      // Check selected mode
      final matchesMode =
          _selectedMode == 'All' ||
          entry.mode.toLowerCase() ==
              _selectedMode.toLowerCase();

      // Search across all relevant fields
      final searchableText = [
        'juz ${entry.juz}',
        entry.juz.toString(),
        entry.surah,
        entry.completedOn,
        entry.mode,
        entry.note,
      ].join(' ').toLowerCase();

      final matchesSearch =
          searchableText.contains(query);

      return matchesMode && matchesSearch;

    }).toList();

    return Scaffold(

      // APP BAR
      appBar: AppBar(
        title: const Text('Khatmah Tracker'),

        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            tooltip: 'Add Juz',
            onPressed: _add,
          ),
        ],
      ),

      body: Column(
        children: [

          // PROGRESS HEADER
          ProgressHeader(
            count: completedJuzCount,
          ),

          // SEARCH BAR
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search Juz, Surah or notes',
                prefixIcon: Icon(Icons.search),
              ),

              onChanged: (value) {
                setState(() {
                  _search = value;
                });
              },
            ),
          ),

          const SizedBox(height: 10),

          // READING MODE FILTER CHIPS
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),

            child: Row(
              children: _modes.map((mode) {

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                  ),

                  child: FilterChip(
                    label: Text(mode),

                    selected: _selectedMode == mode,

                    onSelected: (_) {
                      setState(() {
                        _selectedMode = mode;
                      });
                    },
                  ),
                );

              }).toList(),
            ),
          ),

          const SizedBox(height: 8),

          // JUZ LIST
          Expanded(
            child: shownEntries.isEmpty

                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Icon(
                          Icons.menu_book_rounded,
                          size: 55,
                          color: Colors.grey.shade400,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          juzEntries.isEmpty
                              ? 'No completed Juz yet'
                              : 'No matching Juz found',

                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )

                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      6,
                      16,
                      16,
                    ),

                    itemCount: shownEntries.length,

                    itemBuilder: (context, index) {

                      final entry = shownEntries[index];

                      return GestureDetector(
                        onTap: () => _openDetails(entry),
                        child: JuzCard(
                          entry: entry,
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
