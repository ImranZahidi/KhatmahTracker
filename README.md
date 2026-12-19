# Khatmah Tracker

This is an app built with Flutter for recording Quran reading and tracking progress towards completing all **30 juz'**.

> CSCI 4311 – Mobile Application Development (Section 2) · **Topic 20: Khatmah Tracker**

Youtube link - https://www.youtube.com/watch?v=bU8sD18t5l8

---

## Table of Contents

1. [How to run](#how-to-run)
2. [App features](#app-features)
3. [Screens](#screens)
4. [Project structure](#project-structure)
5. [Team and contribution](#team-and-contribution)

---

## How to run

**Requirements:** Flutter 3.47.6 (stable), Dart 3.13.5, and an Android emulator or phone.

```
git clone https://github.com/ImranZahidi/KhatmahTracker.git
cd KhatmahTracker
flutter pub get
flutter run
```

---

## App features

### Core spec (all 7 required)

- [x] **4 screens + navigation** — Juz List, Juz Details, Add/Edit and Profile, connected by a bottom navigation shell and `Navigator`
- [x] **Model class with 5+ fields** — `KhatmahEntry` (juz, surah range, completion date, reading mode, notes)
- [x] **Full CRUD** — add, view, edit and delete juz' records (delete asks "Are you sure?" first)
- [x] **Data survives a restart** — the list is loaded and saved with `shared_preferences` (`EntryStorage`)
- [x] **Search / filter** — search bar filters as you type (by juz' number, surah range, date, mode or notes), filter chips: All / Tilawah / Hifz
- [x] **Form validation** — juz' number must be 1–30, no duplicate juz' number, surah range required, reading mode required, completion date required (and cannot be in the future)
- [x] **Custom widget reused in 2 places** — `ProgressHeader` on the Juz List and Profile screens

### Special twist

- [x] **Progress towards 30 juz'** — "X of 30 juz'" counts the unique completed juz' numbers, worked out from the list (never stored)

### Extensions (members − 1 = 3)

- [x] **E3** Statistics card — "Reading Statistics" on the Profile screen: completed juz', remaining juz', and how many records are Tilawah and Hifz
- [x] **E7** Empty state — friendly icon and message when there are no records ("No completed Juz yet") or no search results ("No matching Juz found")
- [x] **E9** Dark mode toggle (on the Profile screen)

---

## Screens

| Juz List | Juz Details | Add / Edit | Profile | Profile (dark mode) |
|---|---|---|---|---|
| ![Juz List](screenshots/list.png) | ![Juz Details](screenshots/details.png) | ![Add Edit](screenshots/add_edit.png) | ![Profile](screenshots/profile.png) | ![Profile in dark mode](screenshots/profile_dark.png) |

---

## Project structure

```
lib/
  main.dart                      starts the app
  app.dart                       sets up the app (MaterialApp): name, theme, dark mode and first screen
  shell_screen.dart              bottom navigation: holds, loads and saves the shared list of entries
  data/
    sample_juz_entries.dart      sample records shown the first time the app opens
  models/
    khatmah_entry.dart           KhatmahEntry model (one juz' record) with toJson / fromJson
  screens/
    list_screen.dart             Juz List: progress, search, mode filter chips, empty state
    juz_details_screen.dart      Juz Details: one record, with Edit and Delete
    add_edit_screen.dart         Add/Edit form with validation
    profile_screen.dart          Profile: progress, reading statistics, dark mode, team
  services/
    entry_storage.dart           saves and loads the records with shared_preferences
  theme/
    app_colors.dart              the app's colours
    app_theme.dart               light and dark themes
  widgets/
    progress_header.dart         "X of 30 juz'" progress bar (reused on 2 screens)
    juz_card.dart                one juz' record in the list
    statistics_card.dart         Reading Statistics card (E3)
```

---

## Team and contribution

| Member | Matric | Built |
|---|---|---|
| Muhammad Imran Zahidi bin Mohd Khalil | 2318165 | `KhatmahEntry` model, sample data, app theme and colours, app setup (`app.dart`), Juz Details screen, `JuzCard` widget, Reading Statistics card (E3), dark mode toggle (E9) |
| Muhammad Ilham bin Mohd Hisham | 2316961 | Juz List screen (search, mode filter chips, empty state), `ProgressHeader` widget |
| Muhammad Aiman bin Abdul Raza | 2312215 | Add/Edit form screen, local storage (`EntryStorage`, `shared_preferences`) |
| Muhammad Ikhwan bin Mat Suhairi | 2317327 | Profile screen, bottom navigation shell, shared data in the shell, app integration, testing, README |

---
