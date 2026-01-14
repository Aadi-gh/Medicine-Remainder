# Android SDK Setup - Final Steps

## ✅ Android SDK Found
Location: `C:\Users\Aditya Ghadge\AppData\Local\Android\Sdk`

## ⚠️ Missing Component
**cmdline-tools** - Required for Flutter to work with Android

---

## Quick Fix - Install Command Line Tools

### Option 1: Through Android Studio (Easiest)

1. **Open Android Studio**

2. **Go to SDK Manager:**
   - Click **More Actions** (3 dots) on welcome screen
   - OR **Tools → SDK Manager** if project is open

3. **Install Command Line Tools:**
   - Click **SDK Tools** tab
   - Check ☑ **Android SDK Command-line Tools (latest)**
   - Click **Apply** → **OK**
   - Wait for installation to complete

4. **Accept Licenses:**
   Open PowerShell and run:
   ```powershell
   C:\flutter\bin\flutter.bat doctor --android-licenses
   ```
   Type `y` for all prompts

5. **Verify:**
   ```powershell
   C:\flutter\bin\flutter.bat doctor
   ```

---

### Option 2: Manual Install (If Option 1 doesn't work)

Download from: https://developer.android.com/studio#command-line-tools-only

1. Download **commandlinetools-win-*.zip**
2. Extract to: `C:\Users\Aditya Ghadge\AppData\Local\Android\Sdk\cmdline-tools\latest`
3. Run licenses command above

---

## After Setup

### Create Android Emulator

1. Open Android Studio
2. **Tools → Device Manager**
3. **Create Device**
4. Select **Pixel 5** → **Next**
5. Download system image (API 30+) → **Next** → **Finish**
6. Click ▶ to start emulator

### Run the Medicine Reminder App

```powershell
cd d:\medicine
C:\flutter\bin\flutter.bat devices
C:\flutter\bin\flutter.bat run
```

### Or Build APK

```powershell
C:\flutter\bin\flutter.bat build apk --release
```

APK location: `d:\medicine\build\app\outputs\flutter-apk\app-release.apk`

---

**Do Option 1 first - it's the easiest!**
