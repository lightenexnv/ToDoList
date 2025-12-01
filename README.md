<div align="center">

# ✅ ToDooo – Minimal GetX To-Do App

An elegant Flutter to-do experience that keeps your daily tasks organised, themed, and delightful. **ToDooo** focuses on a single fast workflow: add what you need to get done and track progress without distractions. It leverages **GetX** for state management, provides manual light/dark theming, and ships with friendly greetings so the UI always feels alive.

<div>
  <img src="assets/screenshots/Screenshot_20251201_115926.png" width="220" alt="Home preview" />
  <img src="assets/screenshots/Screenshot_20251201_120132.png" width="220" alt="Dark mode preview" />
  <img src="assets/screenshots/Screenshot_20251201_120142.png" width="220" alt="Task list preview" />
  <img src="assets/screenshots/Screenshot_20251201_120841.png" width="220" alt="Input and stats preview" />
</div>

</div>

---

## ✨ Features

### 🧾 Task Management
- Add tasks instantly with inline validation and feedback.
- Tick items with circular checkboxes to toggle completion state.
- Delete tasks using swipe-friendly trailing actions.

### 📊 Progress Snapshot
- Large circular indicator with custom colours to visualise progress.
- Companion stats text shows completion percentage and status.

### 🌗 Manual Theme Toggle
- Toggle button switches between light and dark modes via `ThemeController`.
- Text field background, FAB text colour, and list items react to theme state.

### 👋 Smart Greetings
- `GreetingController` surfaces time-aware greetings (morning, afternoon, evening, night) on launch.

### ⚙️ GetX-Powered Architecture
- `ToDoController`, `ThemeController`, and `GreetingController` keep UI reactive without boilerplate.
- `Obx` widgets ensure instant state updates for inputs, buttons, and task lists.

---

## 🧠 Tech Stack

| Layer        | Tech Used                        |
|--------------|----------------------------------|
| **Framework**| Flutter 3.x, Dart 3.x            |
| **State**    | GetX                             |
| **UI Kit**   | Material Design                  |
| **Tooling**  | Android Studio / VS Code         |
| **Platforms**| Android, iOS, Web, Windows, macOS, Linux |

---

## 🗂 Folder Structure

```
ToDooo/
├── lib/
│   ├── controllers/
│   │   └── controller.dart      # Task, Theme, Greeting controllers
│   ├── FirstPage.dart           # Main to-do screen (UI)
│   └── main.dart                # App entry & GetMaterialApp setup
├── assets/
│   └── screenshots/             # Sample UI captures
├── android/                     # Android host
├── ios/                         # iOS host
├── web/                         # Web build files
├── linux/                       # Linux desktop host
├── macos/                       # macOS desktop host
├── windows/                     # Windows desktop host
├── pubspec.yaml                 # Dependencies
└── README.md                    # You're here
```

Screenshots referenced above live at `assets/screenshots/` inside this repository (`D:\Coding\flutterprojects\statemanagementpractice\assets\screenshots` on disk).

---

## 🧪 Setup Locally

1. **Clone**
   ```bash
   git clone https://github.com/yourusername/todooo.git
   cd todooo
   ```
2. **Install dependencies**
   ```bash
   flutter pub get
   ```
3. **Verify environment**
   ```bash
   flutter doctor
   ```
4. **Run**
   ```bash
   flutter run
   ```

Target a specific device:
```bash
flutter devices
flutter run -d <device_id>
```

---

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ Linux
- ✅ macOS

---

## 🎨 Design Highlights

- **Minimal palette** centred around teal accent `#14CBB4`.
- **Responsive layout** built with `SingleChildScrollView`, `SizedBox`, and `Get.height` helpers.
- **Rounded components** (text fields, buttons, cards) for a soft look.
- **Dynamic input styling** that adapts to theme state.
- **Large typography** for progress stats to keep focus on completion.

---

## 🚀 Getting Started Checklist

1. Install Flutter SDK ≥ 3.9 and Dart ≥ 3.0.
2. Ensure Android Studio or VS Code has Flutter extensions.
3. (macOS) Install Xcode for iOS compilation.
4. Run `flutter pub get`.
5. Connect/emulate a device.
6. Launch `flutter run`.

---

## 🔧 Development Notes

- Main screen lives in `lib/FirstPage.dart` as `TodoPage`.
- `ToDoController` manages the reactive `tasks` list (`RxList<Task>`).
- `ThemeController.ToggleDark()` switches the `ThemeMode` application-wide.
- `GreetingController` updates greeting text in `onInit`.

### Key Dependencies

```
get: ^4.6.6
cupertino_icons: ^1.0.8
```

---

## 🤝 Contributing

1. Fork the repo.
2. Create a branch: `git checkout -b feature/my-improvement`.
3. Commit: `git commit -m "Add improvement"`.
4. Push: `git push origin feature/my-improvement`.
5. Open a Pull Request describing your changes.

---

## 👨‍💻 Author

**Neil Verma**

---

## 🙏 Acknowledgements

- Flutter team for the framework.
- GetX maintainers for the lightweight state solution.
- Everyone giving feedback and inspiration for minimalist productivity apps.

---

**Made with ❤️ in Flutter**


A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
