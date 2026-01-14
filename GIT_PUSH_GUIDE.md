# How to Push Medicine Reminder Code to GitHub

Git is not currently installed on your system. Follow these steps to install Git and push your code to GitHub.

---

## Step 1: Install Git for Windows

1. **Download Git**:
   - Go to: https://git-scm.com/download/win
   - Download the latest version for Windows (64-bit)

2. **Install Git**:
   - Run the downloaded installer
   - Use default settings (just click "Next" through all options)
   - **Important**: Make sure "Git from the command line and also from 3rd-party software" is selected

3. **Verify Installation**:
   - Open a **NEW** PowerShell window
   - Run: `git --version`
   - You should see something like: `git version 2.x.x`

---

## Step 2: Configure Git (First Time Only)

Open PowerShell and run these commands (replace with your actual GitHub email):

```powershell
git config --global user.name "Aadi-gh"
git config --global user.email "your-email@example.com"
```

---

## Step 3: Push Code to GitHub

Once Git is installed, run these commands in PowerShell:

```powershell
# Navigate to your project
cd d:\medicine

# Initialize Git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Medicine Reminder Flutter app"

# Add GitHub remote repository
git remote add origin https://github.com/Aadi-gh/Medicine-Remainder.git

# Push to GitHub
git branch -M main
git push -u origin main
```

---

## Step 4: Authenticate with GitHub

When you run `git push`, you'll be prompted to authenticate:

### Option 1: Personal Access Token (Recommended)

1. Go to GitHub: https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Give it a name (e.g., "Medicine Reminder")
4. Select scopes: Check **repo** (full control of private repositories)
5. Click "Generate token"
6. **Copy the token** (you won't see it again!)
7. When prompted for password during `git push`, paste the token

### Option 2: GitHub Desktop (Easier)

1. Download GitHub Desktop: https://desktop.github.com/
2. Install and sign in with your GitHub account
3. Click "Add" → "Add existing repository"
4. Select `d:\medicine` folder
5. Click "Publish repository"
6. Uncheck "Keep this code private" if you want it public
7. Click "Publish repository"

---

## Quick Commands Reference

After Git is installed, here's what you'll run:

```powershell
cd d:\medicine
git init
git add .
git commit -m "Initial commit: Medicine Reminder Flutter app"
git remote add origin https://github.com/Aadi-gh/Medicine-Remainder.git
git branch -M main
git push -u origin main
```

---

## Troubleshooting

### "Repository not found" error
- Make sure the repository exists on GitHub
- Create it at: https://github.com/new
- Name it: `Medicine-Remainder`
- Don't initialize with README (your code already has one)

### "Authentication failed" error
- Use a Personal Access Token instead of your password
- See "Option 1: Personal Access Token" above

### "Permission denied" error
- Make sure you're logged into the correct GitHub account
- Check that you have write access to the repository

---

## What Gets Pushed

All your Flutter code will be pushed to GitHub:
- ✅ All Dart source files (`lib/` folder)
- ✅ Android configuration files
- ✅ `pubspec.yaml` with dependencies
- ✅ `.gitignore` (excludes build files automatically)
- ✅ README and documentation files

**Build artifacts and generated files are automatically excluded** by the `.gitignore` file.

---

## After Pushing

Once pushed, your code will be available at:
```
https://github.com/Aadi-gh/Medicine-Remainder
```

You can share this link with others, and they can clone and run your app!

---

## Need Help?

If you encounter any issues:
1. Make sure Git is installed: `git --version`
2. Make sure you're in the correct directory: `cd d:\medicine`
3. Check your GitHub repository exists
4. Verify your authentication (use Personal Access Token)

**Let me know once Git is installed, and I can help you push the code!**
