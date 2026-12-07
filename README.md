![alt text](image.png)# To-Do App (Flutter + Firebase)

A full-featured task management Flutter application built with **Provider**, **Firebase Authentication**, **Cloud Firestore (real-time streams)**, **Light & Dark themes**, and **English / Arabic localization**.

---

## Features

- **Animated Splash Screen** (`SplashScreen`): Adapts automatically to Light (`#DFECDB`) and Dark (`#060E1E`) modes with scale/fade entrance animations and auto-login routing.
- **Firebase Authentication**:
  - Sign Up (`RegisterScreen`) with validation and automatic persistence of `AppUser` profile data (`authId`, `fullName`, `email`, `mobileNumber`) in Firestore.
  - Login (`LoginScreen`) with error handling and persistent session auto-login.
  - Logout confirmation dialog from `HomeScreen`.
- **Real-Time Tasks with Cloud Firestore**:
  - Per-user subcollection structure: `users/{userId}/tasks/{taskId}`.
  - Live synchronization via `StreamBuilder` (`TasksCollection.listenForTasks`) using `.snapshots()`.
  - Filtered by selected calendar day (`dateOnly` in milliseconds) and ordered chronologically by time (`orderBy('time', descending: false)`).
- **Add, Edit, Complete & Delete Tasks**:
  - **Add Task** (`AddTaskBottomSheet`): Modal bottom sheet with `MaterialTextFormField`, `DateFormField` (`showDatePicker`), and `TimeFormField` (`showTimePicker`).
  - **Edit Task** (`EditTaskScreen`): Tap any task card to open a dedicated edit screen with animated card transition and save updates directly to Firestore.
  - **Toggle Done (`isDone`)**: Tap the check button (or `Done!` badge) on any `TaskItem` to update completion status in Firestore with smooth `AnimatedSwitcher` and `AnimatedContainer` animations.
  - **Delete Task**: Swipe right (`flutter_slidable`) on a `TaskItem`, confirm via dialog (`Confirm` / `No`), and remove from Firestore with loading & retry handling.
- **Calendar Timeline**: Interactive horizontal date selector powered by `easy_date_timeline` with Light/Dark theming and localized weekday/month names.
- **Settings (`SettingScreen`)**:
  - **Language**: Switch seamlessly between **English (`en`)** and **Arabic (`ar`)** with full RTL/LTR support.
  - **Theme Mode**: Switch between **Light** and **Dark** themes.
  - Preferences are persisted locally via `shared_preferences`.

---

## Project Structure

```text
lib/
├── database/
│   ├── collections/
│   │   ├── tasks_collection.dart    # Firestore CRUD, snapshots stream, orderBy('time')
│   │   └── users_collection.dart    # Firestore users collection helper
│   └── models/
│       ├── app_user.dart            # User model (fromFireStore / toFireStore)
│       └── task.dart                # Task model (id, title, description, date, time, isDone)
├── l10n/
│   └── app_localizations.dart       # English & Arabic translations + BuildContext extension
├── providers/
│   ├── app_auth_provider.dart       # Firebase Auth state & operations
│   ├── settings_provider.dart       # ThemeMode & Locale state with SharedPreferences
│   └── task_provider.dart           # Task CRUD & real-time stream wrapper
├── ui/
│   ├── common/
│   │   ├── custom_text_form_field.dart
│   │   ├── date_form_field.dart
│   │   ├── material_text_form_field.dart
│   │   ├── picker_form_field.dart
│   │   └── time_form_field.dart
│   ├── home/
│   │   ├── add_task/add_task_bottom_sheet.dart
│   │   ├── edit_task/edit_task_screen.dart
│   │   ├── list/
│   │   │   ├── task_item.dart
│   │   │   └── task_list_screen.dart
│   │   ├── setting/setting_screen.dart
│   │   └── home_screen.dart
│   ├── login/login_screen.dart
│   ├── register/register_screen.dart
│   ├── splash/splash_screen.dart
│   └── utils/
│       ├── app_date_utils.dart      # DateTime.dateOnly() & intl date formatting
│       ├── app_theme.dart           # Light & Dark ThemeData definitions
│       ├── app_time_utils.dart      # TimeOfDay.timeOnly() & intl time formatting
│       ├── dialog_utils.dart
│       └── validation_utils.dart
├── firebase_options.dart
└── main.dart                        # MultiProvider, localization, theme & routing
```

---

## Firestore Index Requirement

Because `listenForTasks` queries `.where('date', isEqualTo: selectedDate)` and orders by `.orderBy('time', descending: false)`, Firestore requires a **composite index** on the `tasks` collection:

- **Collection ID:** `tasks`
- **Fields:**
  1. `date` — `Ascending`
  2. `time` — `Ascending`
- **Query scope:** `Collection`

The index definition is also included in `firestore.indexes.json`. You can either deploy it via Firebase CLI (`firebase deploy --only firestore:indexes`) or click the automatic index creation link printed by Firestore on first query if not yet created.

---

## Packages Used

- `firebase_core`, `firebase_auth`, `cloud_firestore`
- `provider`
- `shared_preferences`
- `flutter_localizations` & `intl`
- `easy_date_timeline`
- `flutter_slidable`

---

## Running & Testing

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
