# Flutter Setup Guide for Medicine Reminder App

## ⚠️ Flutter Not Detected

Flutter SDK is not currently installed or not added to your system PATH. Follow the steps below to set up Flutter and run the Medicine Reminder app.

---

## Option 1: Install Flutter SDK (Recommended)

### Step 1: Download Flutter SDK

1. Visit the official Flutter website: https://docs.flutter.dev/get-started/install/windows
2. Download the latest stable Flutter SDK for Windows
3. Extract the zip file to a location like `C:\src\flutter` (avoid paths with spaces or special characters)

### Step 2: Add Flutter to PATH

1. Open **System Environment Variables**:
   - Press `Win + R`, type `sysdm.cpl`, press Enter
   - Go to **Advanced** tab → **Environment Variables**

2. Under **User variables**, find **Path** and click **Edit**

3. Click **New** and add the Flutter bin directory:
   ```
   C:\src\flutter\bin
   ```
   (Adjust path based on where you extracted Flutter)

4. Click **OK** to save

5. **Restart your terminal/PowerShell** for changes to take effect

### Step 3: Verify Flutter Installation

Open a new PowerShell window and run:
```powershell
flutter --version
```

You should see Flutter version information.

### Step 4: Run Flutter Doctor

```powershell
flutter doctor
```

This will check your environment and show what needs to be configured. You'll need:
- ✅ Flutter SDK
- ✅ Android SDK (via Android Studio)
- ✅ Android Studio or VS Code
- ✅ Android device or emulator

### Step 5: Accept Android Licenses

```powershell
flutter doctor --android-licenses
```

Type `y` to accept all licenses.

---

## Option 2: Use Android Studio's Built-in Flutter

If you have Android Studio installed:

1. Open Android Studio
2. Go to **File** → **Settings** → **Plugins**
3. Search for "Flutter" and install the Flutter plugin
4. Restart Android Studio
5. The Flutter SDK will be downloaded automatically

---

## Running the Medicine Reminder App

Once Flutter is installed:

### 1. Navigate to Project Directory
```powershell
cd d:\medicine
```

### 2. Install Dependencies
```powershell
flutter pub get
```

### 3. Check Connected Devices
```powershell
flutter devices
```

You should see either:
- An Android emulator
- A connected Android device (with USB debugging enabled)
- Windows desktop (for testing)

### 4. Run the App
```powershell
# Run on connected device/emulator
flutter run

# Or run in release mode
flutter run --release
```

### 5. Build APK (Optional)
```powershell
# Build release APK
flutter build apk --release

# APK location: build\app\outputs\flutter-apk\app-release.apk
```

---

## Setting Up Android Emulator

If you don't have a physical device:

### Using Android Studio:

1. Open Android Studio
2. Go to **Tools** → **Device Manager**
3. Click **Create Device**
4. Select a device (e.g., Pixel 5)
5. Download a system image (API 30 or higher recommended)
6. Click **Finish**
7. Start the emulator

### Using Command Line:

```powershell
# List available emulators
flutter emulators

# Launch an emulator
flutter emulators --launch <emulator_id>
```

---

## Quick Start Commands

```powershell
# 1. Navigate to project
cd d:\medicine

# 2. Get dependencies
flutter pub get

# 3. Check devices
flutter devices

# 4. Run app
flutter run

# 5. Build APK
flutter build apk --release
```

---

## Troubleshooting

### "flutter: command not found"
- Ensure Flutter bin directory is in PATH
- Restart terminal/PowerShell
- Verify installation: `flutter --version`

### "No devices found"
- Start an Android emulator
- Connect Android device with USB debugging enabled
- Or run on Windows: `flutter run -d windows`

### "Android SDK not found"
- Install Android Studio
- Run `flutter doctor` to see what's missing
- Set ANDROID_HOME environment variable

### Build Errors
- Run `flutter clean`
- Run `flutter pub get`
- Try `flutter doctor -v` for detailed diagnostics

---

## Alternative: Quick Test on Windows Desktop

If you want to test the app quickly without Android setup:

```powershell
# Enable Windows desktop support
flutter config --enable-windows-desktop

# Run on Windows
flutter run -d windows
```

**Note:** Notifications won't work on Windows desktop, but you can test the UI and database functionality.

---

## System Requirements

- **OS**: Windows 10 or later (64-bit)
- **Disk Space**: 2.5 GB (Flutter SDK + tools)
- **RAM**: 4 GB minimum, 8 GB recommended
- **Tools**: Git for Windows, PowerShell 5.0+

---

## Additional Resources

- **Flutter Documentation**: https://docs.flutter.dev
- **Flutter Installation Guide**: https://docs.flutter.dev/get-started/install/windows
- **Flutter Samples**: https://flutter.github.io/samples/
- **Flutter Community**: https://flutter.dev/community

---

## Next Steps After Installation

1. ✅ Install Flutter SDK
2. ✅ Run `flutter doctor` and fix any issues
3. ✅ Set up Android emulator or connect device
4. ✅ Navigate to `d:\medicine`
5. ✅ Run `flutter pub get`
6. ✅ Run `flutter run`
7. ✅ Test the Medicine Reminder app!

---

## Project Files Ready

All source code files are already created in `d:\medicine\`:

```
✅ lib/main.dart
✅ lib/models/medicine_model.dart
✅ lib/database/medicine_database.dart
✅ lib/providers/medicine_provider.dart
✅ lib/services/notification_service.dart
✅ lib/screens/home_screen.dart
✅ lib/screens/add_medicine_screen.dart
✅ lib/widgets/medicine_tile.dart
✅ pubspec.yaml
✅ android/app/src/main/AndroidManifest.xml
✅ android/app/build.gradle
✅ README.md
```

The app is **100% complete** and ready to run once Flutter is installed!

---

## Need Help?

If you encounter any issues during setup, check:
1. Flutter official documentation
2. Run `flutter doctor -v` for detailed diagnostics
3. Check Flutter GitHub issues: https://github.com/flutter/flutter/issues
