# Medicine Reminder 💊

A Flutter Android application for managing medicine reminders with local notifications and SQLite database.

[![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)](https://flutter.dev/)
[![Android](https://img.shields.io/badge/Android-API%2021+-green.svg)](https://developer.android.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

## ✨ Features

- 📝 **Add Medicines**: Easily add medicines with name, dose, and scheduled time
- 📋 **View List**: See all medicines sorted by time in a clean interface
- 🔔 **Daily Notifications**: Receive automatic reminders at scheduled times
- 💾 **Offline Storage**: All data stored locally using SQLite
- 🎨 **Material Design**: Beautiful UI with Teal/Orange color scheme
- 🔄 **State Management**: Efficient state handling with Provider pattern
- 🌙 **Background Notifications**: Reminders work even when app is closed

## 📱 Screenshots

*Screenshots will be added soon*

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Android SDK (API 21+)
- Android device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/Aadi-gh/Medicine-Remainder.git
   cd Medicine-Remainder
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build APK

To build a release APK for distribution:

```bash
flutter build apk --release
```

The APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point with theme configuration
├── models/
│   └── medicine_model.dart        # Medicine data model
├── database/
│   └── medicine_database.dart     # SQLite database operations
├── providers/
│   └── medicine_provider.dart     # State management with Provider
├── services/
│   └── notification_service.dart  # Local notification handling
├── screens/
│   ├── home_screen.dart           # Main screen with medicine list
│   └── add_medicine_screen.dart   # Add/Edit medicine form
└── widgets/
    └── medicine_tile.dart         # Medicine list item widget
```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `provider` | ^6.1.1 | State management |
| `sqflite` | ^2.3.0 | SQLite database |
| `path` | ^1.8.3 | Path utilities |
| `flutter_local_notifications` | ^17.2.4 | Local notifications |
| `timezone` | ^0.9.2 | Timezone support |
| `intl` | ^0.18.1 | Date/time formatting |

## 🎯 Usage

1. **Add Medicine**
   - Tap the orange floating action button (+)
   - Enter medicine name (e.g., "Aspirin")
   - Enter dose (e.g., "1 tablet", "5ml")
   - Select time using the time picker
   - Tap "Save Medicine"

2. **View Medicines**
   - All medicines are displayed on the home screen
   - Sorted automatically by time (earliest first)
   - Shows medicine name, dose, and time

3. **Delete Medicine**
   - Tap the delete icon on any medicine
   - Confirm deletion in the dialog

4. **Notifications**
   - Notifications are scheduled automatically when you add a medicine
   - Receive daily reminders at the scheduled time
   - Works even when the app is closed

## 🔐 Permissions

The app requires the following Android permissions:

- `RECEIVE_BOOT_COMPLETED` - Reschedule notifications after device restart
- `SCHEDULE_EXACT_ALARM` - Schedule exact time notifications
- `POST_NOTIFICATIONS` - Display notifications (Android 13+)
- `VIBRATE` - Vibrate on notification
- `WAKE_LOCK` - Wake device for notifications

## 🎨 Design

- **Primary Color**: Teal (#009688)
- **Accent Color**: Orange
- **Design System**: Material Design 3
- **Theme**: Light mode with clean, modern UI

## 🛠️ Technical Details

- **State Management**: Provider pattern
- **Database**: SQLite with sqflite package
- **Notifications**: flutter_local_notifications with timezone support
- **Architecture**: Clean separation of concerns (Models, Views, Services, Providers)
- **Target SDK**: Android 13+ (API 36)
- **Min SDK**: Android 5.0 (API 21)

## 📝 Notes

- ✅ All data is stored locally on the device
- ✅ No internet connection required
- ✅ Notifications persist across app restarts
- ✅ Medicines are automatically sorted by time
- ✅ Form validation ensures all fields are filled

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

**Aadi-gh**

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design for the design guidelines
- All open-source contributors

---

**Made with ❤️ using Flutter**
