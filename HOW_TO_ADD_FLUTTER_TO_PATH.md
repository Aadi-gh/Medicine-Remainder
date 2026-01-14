# ⚡ Quick Flutter PATH Setup

## The Problem
Flutter is downloaded but not accessible because it's not in your system PATH.

## The Solution (3 Steps)

### Step 1: Add Flutter to PATH

1. Press `Windows Key + R` on your keyboard
2. Type: `sysdm.cpl` and press Enter
3. Click the **"Advanced"** tab
4. Click **"Environment Variables"** button at the bottom
5. In the **"User variables"** section (top half), find and click on **"Path"**
6. Click **"Edit"** button
7. Click **"New"** button
8. Type: `C:\flutter\bin` (or wherever you extracted Flutter)
9. Click **"OK"** on all windows

### Step 2: Restart Terminal

**IMPORTANT:** Close this PowerShell window completely and open a NEW one.
The PATH changes only take effect in new terminal sessions.

### Step 3: Test Flutter

In the NEW PowerShell window, run:

```powershell
flutter --version
```

You should see something like:
```
Flutter 3.x.x • channel stable
```

---

## Then Run the App

Once `flutter --version` works:

```powershell
cd d:\medicine
flutter pub get
flutter doctor
flutter run
```

---

## Visual Guide

**Where is Flutter installed?**
- Check if you have: `C:\flutter\bin\flutter.bat`
- If it's somewhere else (like `C:\src\flutter`), use that path instead

**Can't find Environment Variables?**
1. Right-click "This PC" → Properties
2. Click "Advanced system settings"
3. Click "Environment Variables"

---

## Still Not Working?

If `flutter --version` still doesn't work after restarting terminal:

1. Make sure you extracted Flutter to `C:\flutter` (not in Downloads)
2. Verify the file exists: `C:\flutter\bin\flutter.bat`
3. Make sure you clicked OK on ALL dialogs in Environment Variables
4. Make sure you opened a BRAND NEW PowerShell (not the same one)

---

**Once Flutter is working, let me know and I'll help you run the Medicine Reminder app!**
