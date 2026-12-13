import 'package:flutter/material.dart';                          // Import the Flutter Material package for UI components such as Scaffold, AppBar, and Text.
import 'package:khatmah_tracker/widgets/progress_header.dart';   // Import the ProgressHeader widget from the widgets directory, which is a custom widget that displays the user's progress towards completing 30 juz'.
import 'package:khatmah_tracker/models/khatmah_entry.dart';      // The KhatmahEntry model, so this screen knows what one record is (needed for the entries list)
import 'package:khatmah_tracker/widgets/statistics_card.dart';   // The StatisticsCard widget (E3), which shows the reading statistics

class ProfileScreen extends StatelessWidget {   // shows info only, nothing changes → Stateless
  const ProfileScreen({super.key, required this.completedJuz, required this.entries, required this.isDarkMode, required this.onThemeChanged});   // The shell must pass in the juz' count, the list of records, the dark-mode setting and the function that changes it
  final int completedJuz;                                    // The progress number this screen shows. final = it is only displayed, never changed here (that is why the screen stays Stateless)
  final List<KhatmahEntry> entries;                          // All the reading records from the shell, given to the statistics card to count Tilawah and Hifz
  final bool isDarkMode;                                     // Whether dark mode is on, so the switch shows the right position
  final ValueChanged<bool> onThemeChanged;                   // A function from app.dart. Calling it with true/false switches the whole app's theme

  @override
  Widget build(BuildContext context) {                                              // This line defines the build method, which is called whenever the widget needs to be rendered. It takes a BuildContext parameter, which provides information about the location of this widget in the widget tree                  
    return Scaffold(                                                                    // Scaffold widget provide a basic visual structure for the screen, including an AppBar and a body, and other UI components
      appBar: AppBar(                                                                   // AppBar widget is the top bar of the profile screen
        title: const Text('Profile'),                                                   // This is the title of the AppBar, which is a Text widget that displays the string
        bottom: PreferredSize(                                                          // this means that the bottom area of the AppBar will have a preferred size, which is set to a height of 1 pixel. This is done to add a thin divider line below the AppBar.
          preferredSize: const Size.fromHeight(1),                                      // This line sets the preferred size of the bottom area of the AppBar to a height of 1 pixel(very small)
          child: Divider(height: 1, thickness: 0.3, color: isDarkMode ? Colors.grey : Colors.black)         // This line adds a Divider widget to the bottom area of the AppBar, which is a horizontal line that separates the AppBar from the body of the screen
        ),
      ),
      body: SingleChildScrollView(                             // SingleChildScrollView widget allows the content of the body to be scrollable if it exceeds the available space on the screen
        child: Padding(                                        // Padding widget adds padding around its child widget, which is a Column in this case
          padding: const EdgeInsets.all(16.0),                       // This line sets the padding to 16 pixels on all sides of the child widget
          child: Column(                                       // Column widget arranges its children vertically
            crossAxisAlignment: CrossAxisAlignment.stretch,    // This line sets the crossAxisAlignment property of the Column to stretch, which means that the children of the Column will expand to fill the available horizontal space
            children: [
              const CircleAvatar(                              // CircleAvatar widget displays a circular image
                radius: 48,
                child: Icon(Icons.menu_book, size: 55),                   // This line adds an Icon widget to the CircleAvatar
              ),
              const SizedBox(height: 16),                                       // SizedBox widget adds a vertical space of 16 pixels between the Icon and the next widget
              Text("Khatmah Tracker",                                     // add a Text widget that displays the name of the app, which is "Khatmah Tracker"
                style: Theme.of(context).textTheme.headlineSmall,         // Sets the style of the Text widget to the headlineSmall style defined in the app's theme, which is a predefined text style that is typically used for headings
                textAlign: TextAlign.center,                              // centre the app name 
              ),                                     
              const SizedBox(height: 8),
              const Text("Version 1.0.0",
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              ProgressHeader(count: completedJuz),         // Show the reusable ProgressHeader widget (made by Ilham) with the real number from the shell, passing in the number of completed juz'
              
              const SizedBox(height: 16),
              // E3 - Reading Statistics
              StatisticsCard(                           // Show the Reading Statistics card
                entries: entries,                       // Give it the list of records so it can count completed, remaining, Tilawah and Hifz
              ),
              const SizedBox(height: 16),
              // E9 - DARK MODE TOGGLE
              Card(
                child: SwitchListTile(                  // A ready-made row with a switch on the right 
                  secondary: const Icon(                // secondary = the icon on the left side of the row
                    Icons.dark_mode_rounded,
                  ),
                  title: const Text(
                    'Dark Mode',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    isDarkMode
                    ? 'Dark theme is enabled'
                    : 'Switch to a darker appearance',
                  ),
                  value: isDarkMode,
                  onChanged: onThemeChanged,          // Flipping the switch calls app.dart's function, which changes the theme for the whole app
                ),
              ),
              const SizedBox(height: 16),

              const Card(child: ListTile(           // Card is a white box with rounded corners and a soft shadow, and ListTiles is a ready-made row layout (leading, title, subtitle, trailing)
                title: Text("About this app", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Track your Quran reading and your progress to 30 juz'"),
              )),
              const SizedBox(height: 16),
              const Card(
                child: Column(                                          // Column arranges the three steps vertically inside the card
                  crossAxisAlignment: CrossAxisAlignment.stretch,       // Stretch each step to fill the full width of the card
                  children: [      
                    ListTile(
                      title: Text("How to use", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),                                     // since there will be many steps (many widgets), children is used instead of child
                    ListTile(
                      leading: CircleAvatar(
                        radius: 12,
                        child: Text("1", style: TextStyle(fontSize: 12)),
                      ),
                      title: Text("Find a juz' in the Juz List"),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 12,
                        child: Text("2", style: TextStyle(fontSize: 12)),
                      ),
                      title: Text("Tap + to add a reading record"),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 12,
                        child: Text("3", style: TextStyle(fontSize: 12)),
                      ),
                      title: Text("Mark a juz' as complete to fill your progress"),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      title: Text("Our team", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        child: Text("IZ", style: TextStyle(fontSize: 12)),
                      ),
                      title: Text("Muhammad Imran Zahidi bin Mohd Khalil"),
                      subtitle: Text("2318165\nCreated model, theme, Juz Details, Juz Card, statistics & dark mode"),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        child: Text("IH", style: TextStyle(fontSize: 12)),
                      ),
                      title: Text("Muhammad Ilham bin Mohd Hisham"),
                      subtitle: Text("2316961\nCreated Juz List, search, filters & progress header"),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        child: Text("MA", style: TextStyle(fontSize: 12)),
                      ),
                      title: Text("Muhammad Aiman bin Abdul Raza"),
                      subtitle: Text("2312215\nCreated Add/Edit, CRUD & storage"),
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        child: Text("IK", style: TextStyle(fontSize: 12)),
                      ),
                      title: Text("Muhammad Ikhwan bin Mat Suhairi"),
                      subtitle: Text("2317327\nCreated Profile, integration & README"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
