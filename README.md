# Khatmah Tracker (Topic 20)

This is an app designed using Flutter used for recording Quran reading and tracking progress towards completing all **30 juz'**.

> CSCI 4311 - Mobile Application Development (Section 2) 

---

## Table of Contents

1. [How to run](#how-to-run)
2. [App Features](#features)
3. [Screens](#screens)
4. [Project structure](#project-structure)
5. [Team and contribution](#team-and-contribution)

---

## How to run

**Requirements:** Flutter 3.47.6 (stable), Dart 3.13.5, an Android emulator or phone.

```
git clone [THE REPO LINK]
cd KhatmahTracker
flutter pub get
flutter run
```

---

## Features

### Core spec (all 7 required)

- [x] **4 screens + navigation** — Surah List, Surah Details, Add/Edit, Profile (bottom navigation shell)
- [ ] **Model class with 5+ fields** — `KhatmahEntry`
- [ ] **Full CRUD** — add, view, edit, delete (with an "Are you sure?" dialog)
- [ ] **Data survives a restart** — saved with `shared_preferences`
- [ ] **Search / filter** — search bar + status filter chips
- [ ] **Form validation** — at least 2 rules: [RULE 1], [RULE 2]
- [ ] **Custom widget reused in 2 places** — `ProgressHeader` on the Surah List and Profile screens

### Special twist

- [ ] **Progress towards 30 juz'** — "X of 30 juz'" counts unique completed juz' numbers, worked out from the list (never stored)

### Extensions (members − 1 = 3)

- [ ] **E3** Statistics card
- [ ] **E8** Status badge on each surah card
- [ ] **E?** [THIRD EXTENSION]

---

## Screens

| Surah List | Surah Details | Add / Edit | Profile |
|---|---|---|---|
| ![Surah List](screenshots/list.png) | ![Surah Details](screenshots/details.png) | ![Add Edit](screenshots/add_edit.png) | ![Profile](screenshots/profile.png) |

---

## Project structure

```
lib/
  main.dart                  starts the app
  app.dart                   sets up the app (MaterialApp): name, theme and first screen
  shell_screen.dart          bottom navigation, holds the shared list of entries
  data/                      sample data
  models/                    KhatmahEntry
  screens/                   the 4 screens
  services/                  saving and loading (shared_preferences)
  theme/                     colours and theme
  widgets/                   ProgressHeader, SurahCard
```

---

## Team and contribution

| Member | Matric | Built |
|---|---|---|
| Muhammad Imran Zahidi | 2318165 | [WHAT IMRAN BUILT] |
| Muhammad Ilham | 2316961 | [WHAT ILHAM BUILT] |
| Muhammad Aiman | 2312215 | [WHAT AIMAN BUILT] |
| Muhammad Ikhwan bin Mat Suhairi | 2317327 | Profile screen, bottom navigation shell, shared data in the shell, integration, testing, README |

---