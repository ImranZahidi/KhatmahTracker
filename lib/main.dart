import 'package:flutter/material.dart';


void main() {
  runApp(const KhatmahTrackerApp());
}

class KhatmahTrackerApp extends StatelessWidget {
  const KhatmahTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Khatmah Tracker',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B4D),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9F6),
      ),
      home: const MainNavigation(),
    );
  }
}

// MAIN NAVIGATION

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    QuranScreen(),
    AddReadingScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Quran',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Add',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// HOME SCREEN

class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text(
'Khatmah Tracker',
style: TextStyle(fontWeight: FontWeight.bold),
),
),
body: ListView(
padding: const EdgeInsets.all(20),
children: [
const Text(
'Assalamu Alaikum!',
style: TextStyle(
fontSize: 26,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 5),

const Text(
'Keep your Quran reading journey consistent.',
style: TextStyle(color: Colors.grey),
),

const SizedBox(height: 25),

// KHATMAH PROGRESS

Container(
padding: const EdgeInsets.all(22),
decoration: BoxDecoration(
color: const Color(0xFF176B4D),
borderRadius: BorderRadius.circular(20),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
'MY KHATMAH PROGRESS',
style: TextStyle(
color: Colors.white70,
letterSpacing: 1.2,
),
),

const SizedBox(height: 15),

const Text(
'0 / 30 Juz',
style: TextStyle(
color: Colors.white,
fontSize: 35,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 15),

const LinearProgressIndicator(
value: 0,
minHeight: 9,
backgroundColor: Colors.white30,
valueColor: AlwaysStoppedAnimation<Color>(
Colors.white,
),
),

const SizedBox(height: 10),

const Text(
'0% completed',
style: TextStyle(color: Colors.white),
),
],
),
),

const SizedBox(height: 25),

const Text(
'Reading Statistics',
style: TextStyle(
fontSize: 19,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 15),

Row(
children: [
Expanded(
child: _buildStatCard(
'0',
'Completed Juz',
Icons.menu_book,
),
),
const SizedBox(width: 12),
Expanded(
child: _buildStatCard(
'0',
'Completed Surahs',
Icons.bookmark,
),
),
],
),

const SizedBox(height: 25),

const Text(
'Continue Reading',
style: TextStyle(
fontSize: 19,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 10),

const Card(
child: ListTile(
leading: Icon(
Icons.menu_book,
color: Color(0xFF176B4D),
),
title: Text('No reading activity yet'),
subtitle: Text('Start your Quran journey today.'),
),
),
],
),
);
}

Widget _buildStatCard(
String number,
String label,
IconData icon,
) {
return Container(
padding: const EdgeInsets.all(18),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(15),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Icon(icon, color: const Color(0xFF176B4D)),
const SizedBox(height: 12),
Text(
number,
style: const TextStyle(
fontSize: 26,
fontWeight: FontWeight.bold,
),
),
Text(label),
],
),
);
}
}

// QURAN SCREEN

class QuranScreen extends StatelessWidget {
const QuranScreen({super.key});

static const List<Map<String, dynamic>> surahs = [
{
'number': 1,
'name': 'Al-Fatihah',
'arabic': 'الفاتحة',
'verses': 7,
},
{
'number': 2,
'name': 'Al-Baqarah',
'arabic': 'البقرة',
'verses': 286,
},
{
'number': 3,
'name': 'Ali Imran',
'arabic': 'آل عمران',
'verses': 200,
},
{
'number': 4,
'name': 'An-Nisa',
'arabic': 'النساء',
'verses': 176,
},
{
'number': 5,
'name': 'Al-Maidah',
'arabic': 'المائدة',
'verses': 120,
},
];

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Quran Library'),
),
body: ListView.builder(
padding: const EdgeInsets.all(12),
itemCount: surahs.length,
itemBuilder: (context, index) {
final surah = surahs[index];

return Card(
color: Colors.white,
child: ListTile(
leading: CircleAvatar(
backgroundColor: const Color(0xFFE3F2EA),
child: Text('${surah['number']}'),
),
title: Text(
surah['name'],
style: const TextStyle(
fontWeight: FontWeight.bold,
),
),
subtitle: Text('${surah['verses']} verses'),
trailing: Text(
surah['arabic'],
style: const TextStyle(fontSize: 23),
),
onTap: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => SurahDetailScreen(
surah: surah,
),
),
);
},
),
);
},
),
);
}
}

// SURAH DETAIL SCREEN

class SurahDetailScreen extends StatelessWidget {
final Map<String, dynamic> surah;

const SurahDetailScreen({
super.key,
required this.surah,
});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: Text(surah['name']),
),
body: Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
surah['arabic'],
style: const TextStyle(fontSize: 40),
),
const SizedBox(height: 15),
Text(
'${surah['verses']} verses',
style: const TextStyle(fontSize: 18),
),
const SizedBox(height: 20),
const Text(
'Quran verses will be loaded here.',
),
],
),
),
);
}
}

// ADD READING SCREEN

class AddReadingScreen extends StatefulWidget {
const AddReadingScreen({super.key});

@override
State<AddReadingScreen> createState() =>
_AddReadingScreenState();
}

class _AddReadingScreenState extends State<AddReadingScreen> {
final formKey = GlobalKey<FormState>();

String? selectedSurah;
String selectedStatus = 'Currently Reading';

final juzController = TextEditingController();

final List<String> surahNames = [
'Al-Fatihah',
'Al-Baqarah',
'Ali Imran',
'An-Nisa',
'Al-Maidah',
];

@override
void dispose() {
juzController.dispose();
super.dispose();
}

void saveReading() {
if (formKey.currentState!.validate()) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text('Reading information validated!'),
),
);
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Add Reading'),
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Form(
key: formKey,
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
'Record Your Reading',
style: TextStyle(
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 20),

const Text('Select Surah'),

const SizedBox(height: 8),

DropdownButtonFormField<String>(
decoration: const InputDecoration(
border: OutlineInputBorder(),
),
hint: const Text('Choose a Surah'),
items: surahNames.map((surah) {
return DropdownMenuItem(
value: surah,
child: Text(surah),
);
}).toList(),
onChanged: (value) {
setState(() {
selectedSurah = value;
});
},
validator: (value) {
if (value == null) {
return 'Please select a Surah';
}
return null;
},
),

const SizedBox(height: 20),

const Text('Juz Number'),

const SizedBox(height: 8),

TextFormField(
controller: juzController,
keyboardType: TextInputType.number,
decoration: const InputDecoration(
hintText: 'Enter Juz (1–30)',
border: OutlineInputBorder(),
),
validator: (value) {
final juz = int.tryParse(value ?? '');

if (juz == null || juz < 1 || juz > 30) {
return 'Enter a valid Juz number';
}

return null;
},
),

const SizedBox(height: 20),

const Text('Reading Status'),

const SizedBox(height: 8),

DropdownButtonFormField<String>(
initialValue: selectedStatus,
decoration: const InputDecoration(
border: OutlineInputBorder(),
),
items: const [
DropdownMenuItem(
value: 'Not Started',
child: Text('Not Started'),
),
DropdownMenuItem(
value: 'Currently Reading',
child: Text('Currently Reading'),
),
DropdownMenuItem(
value: 'Completed',
child: Text('Completed'),
),
],
onChanged: (value) {
if (value != null) {
setState(() {
selectedStatus = value;
});
}
},
),

const SizedBox(height: 25),

SizedBox(
width: double.infinity,
height: 50,
child: ElevatedButton(
onPressed: saveReading,
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF176B4D),
foregroundColor: Colors.white,
),
child: const Text('Save Reading'),
),
),
],
),
),
),
);
}
}

// PROFILE SCREEN

class ProfileScreen extends StatelessWidget {
const ProfileScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('About Khatmah Tracker'),
),
body: const Center(
child: Padding(
padding: EdgeInsets.all(25),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Icon(
Icons.menu_book,
size: 80,
color: Color(0xFF176B4D),
),
SizedBox(height: 20),
Text(
'Khatmah Tracker',
style: TextStyle(
fontSize: 25,
fontWeight: FontWeight.bold,
),
),
SizedBox(height: 10),
Text(
'A personal Quran reading and '
'Khatmah progress management application.',
textAlign: TextAlign.center,
),
SizedBox(height: 25),
Text('Developed using Flutter and Dart'),
SizedBox(height: 10),
Text('Version 1.0.0'),
],
),
),
),
);
}
}