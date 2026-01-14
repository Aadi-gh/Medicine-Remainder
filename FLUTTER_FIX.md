# Flutter Configuration Fix Guide

## Problem Detected

Your Flutter installation has a configuration issue. The error shows:
```
The Flutter SDK is not available
'pub upgrade' failing
```

This typically means Flutter wasn't extracted properly or environment variables aren't set correctly.

## Solution Steps

### Step 1: Add Flutter to PATH Permanently

1. Press `Win + R`, type `sysdm.cpl`, press Enter
2. Click **Advanced** tab → **Environment Variables**
3. Under **User variables for Aditya Ghadge**, find **Path**, click **Edit**
4. Click **New** and add: `C:\flutter\bin`
5. Click **OK** on all dialogs
6. **IMPORTANT:** Close ALL PowerShell/CMD windows and open a NEW one

### Step 2: Run Flutter Doctor

Open a **NEW** PowerShell window and run:

```powershell
flutter doctor
```

This will:
- Check your Flutter installation
- Download necessary components
- Show what needs to be fixed

### Step 3: Accept Android Licenses

```powershell
flutter doctor --android-licenses
```

Type `y` to accept all licenses.

### Step 4: Verify Installation

```powershell
flutter --version
flutter doctor -v
```

### Step 5: Run the Medicine Reminder App

Once `flutter doctor` shows no critical errors:

```powershell
cd d:\medicine
flutter pub get
flutter devices
flutter run
```

---

## Alternative: Reinstall Flutter

If the above doesn't work, you may need to reinstall:

1. **Delete** the `C:\flutter` folder completely
2. **Download** Flutter again from: https://docs.flutter.dev/get-started/install/windows
3. **Extract** to `C:\flutter` (not Downloads folder)
4. **Add to PATH** as shown above
5. **Restart terminal** and run `flutter doctor`

---

## Quick Test

To test if Flutter is working, open a **NEW** PowerShell and run:

```powershell
flutter --version
```

If you see version information, Flutter is working!
If you still see "command not found", the PATH wasn't set correctly.

---

## Need Help?

Let me know:
1. What does `flutter doctor` show?
2. Did you add Flutter to PATH and restart your terminal?
3. Where exactly did you extract Flutter?
