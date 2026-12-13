import 'package:flutter/material.dart';                                                 // Flutter's Material widgets: Scaffold, NavigationBar, IndexedStack, etc.
import 'package:khatmah_tracker/screens/list_screen.dart';                              // The Juz List screen (Ilham's), shown in tab 0
import 'package:khatmah_tracker/screens/profile_screen.dart';                           // The Profile screen, shown in tab 1
import 'package:khatmah_tracker/models/khatmah_entry.dart';                             // The KhatmahEntry model (Imran's), so the shell screen knows what one record would look like
import 'package:khatmah_tracker/services/entry_storage.dart';                           // saves and loads the list with shared_preferences

class ShellScreen extends StatefulWidget {        // Stateful: it must REMEMBER the current tab, and the one list of entries
  const ShellScreen({super.key, required this.isDarkMode, required this.onThemeChanged});                 // Constructor - app.dart must pass the current dark-mode setting and the function that changes it

  final bool isDarkMode;                                  // Whether dark mode is on, passed down from app.dart so the Profile switch shows the right position                                 
  final ValueChanged<bool> onThemeChanged;                // A callback from app.dart: calling it with true/false switches the whole app's theme.

  @override
  State<ShellScreen> createState() => _ShellScreenState();      // Connects this widget to its State class below, where the tab and the list are remembered                         
}

class _ShellScreenState extends State<ShellScreen> {      // The State class: holds the tab and the list, and rebuilds the screen when they change
  int _tab = 0;                                           // which tab is showing.  0 = Juz List, 1 = Profile.
  List<KhatmahEntry> _entries = [];                       // List of reading records for the whole app. Starts empty until it is loaded
  final _storage = EntryStorage();                        // One storage helper used for every load and save of the reading records

  @override
  void initState() {                                                      // Runs ONCE, when the shell is first created (= when the app opens)
    super.initState();                                                    // Lets Flutter do its own setup first
    _storage.load().then((items) => setState(() => _entries = items));    // Loads the saved list from the phone, then redraws both tabs with it. This makes the data survive a restart
  }

  Future<void> _save(List<KhatmahEntry> updated) async {                  // Called by the Surah List after every add, edit or delete, with the new list
    setState(() => _entries = updated);                                   // Store the new list and redraw, so the List AND Profile update straight away
    await _storage.save(_entries);                                        // Writes the list to the phone so it is still there after the app is closed
  }

  @override
  Widget build(BuildContext context) {                                    // Draws the shell. Runs again every time setState is called
    final completedJuz = _entries                                         // Work out the 30-juz' progress from the list (computed, never stored)
        .expand((e) => e.completedJuzNumbers)                             // Put every juz' number marked complete, from every entry, into one long list. 
        .toSet()                                                          // Remove duplicates, so a juz' marked twice is only counted once
        .length;                                                          // How many unique juz' are complete, e.g. 5

    return Scaffold(                              // NO appBar here, each tab has its own
      body: IndexedStack(                         // Holds both tab screens but shows only ONE, and keeps each tab alive so its scroll position and filters are kept
        index: _tab,                              // show the screen at this position
        children: [                               // The tab screens, in tab order. No "const", because they receive data that changes
          ListScreen(entries: _entries, onChanged: _save),                // Tab 0: Surah List. Shows the shell's list and reports every change back through _save
          ProfileScreen(completedJuz: completedJuz, entries: _entries, isDarkMode: widget.isDarkMode, onThemeChanged: widget.onThemeChanged),          // Tab 1: Profile screem gets the juz' count, the full list (for stats), and the dark-mode setting + switch. widget. = values passed into ShellScreen
        ],
      ),
      bottomNavigationBar: NavigationBar(                       // the bar of buttons at the bottom
        selectedIndex: _tab,                                    // highlight the current tab
        onDestinationSelected: (i) => setState(() => _tab = i), // tapped tab i → remember → redraw
        destinations: [
          NavigationDestination(icon: Icon(Icons.list_outlined),          // outline when NOT selected
              selectedIcon: Icon(Icons.list), label: 'Juz List'),         // filled when selected
          NavigationDestination(icon: Icon(Icons.person_outline),         // outline when NOT selected
              selectedIcon: Icon(Icons.person), label: 'Profile'),        // filled when selected
        ],
      ),
    );
  }
}
//TODO (Ikhwan): Edit the README.md to include the new features of the app, including the new profile screen and the dark mode toggle.