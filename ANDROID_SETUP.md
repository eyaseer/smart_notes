# Android SDK Setup Guide

## সমস্যা
```
[✗] Android toolchain - develop for Android devices
    ✗ ANDROID_HOME = /usr/lib/android-sdk
      but Android SDK not found at this location.
```

Android SDK ইনস্টল করা নেই।

---

## সমাধান - 3টি পদ্ধতি

### পদ্ধতি 1: Ubuntu প্যাকেজ ম্যানেজার (সবচেয়ে সহজ)

```bash
# Android SDK ইনস্টল করুন
sudo apt update
sudo apt install android-sdk android-sdk-platform-tools android-sdk-build-tools

# ANDROID_HOME সেট করুন
echo 'export ANDROID_HOME=/usr/lib/android-sdk' >> ~/.bashrc
echo 'export PATH=$ANDROID_HOME/bin:$PATH' >> ~/.bashrc
source ~/.bashrc

# যাচাই করুন
echo $ANDROID_HOME
flutter doctor
```

---

### পদ্ধতি 2: Manual Download (সম্পূর্ণ নিয়ন্ত্রণ)

```bash
# 1. ডিরেক্টরি তৈরি করুন
mkdir -p ~/Android/sdk
cd ~/Android/sdk

# 2. Command Line Tools ডাউনলোড করুন
# https://developer.android.com/studio#command-tools থেকে
# Linux version ডাউনলোড করুন এবং এক্সট্রাক্ট করুন

# 3. ANDROID_HOME সেট করুন
echo 'export ANDROID_HOME=$HOME/Android/sdk' >> ~/.bashrc
echo 'export PATH=$ANDROID_HOME/cmdline-tools/latest/bin:$PATH' >> ~/.bashrc
source ~/.bashrc

# 4. অনুমোদন দিন
yes | sdkmanager --licenses

# 5. প্রয়োজনীয় প্যাকেজ ইনস্টল করুন
sdkmanager "platforms;android-33"
sdkmanager "build-tools;33.0.0"
sdkmanager "platform-tools"
sdkmanager "emulator"

# 6. যাচাই করুন
flutter doctor
```

---

### পদ্ধতি 3: Android Studio ইনস্টল করুন

```bash
# 1. Android Studio ডাউনলোড করুন
https://developer.android.com/studio

# 2. ইনস্টল করুন
chmod +x android-studio-*.tar.gz
tar -xzf android-studio-*.tar.gz
./android-studio/bin/studio.sh

# 3. প্রথম চালানোর সময়:
#    - Android SDK উইজার্ড চলবে
#    - SDK components স্বয়ংক্রিয়ভাবে ইনস্টল হবে
#    - ANDROID_HOME সেট হয়ে যাবে

# 4. যাচাই করুন
flutter doctor
```

---

## দ্রুত ফিক্স (Ubuntu)

```bash
# সবকিছু এক লাইনে
sudo apt update && sudo apt install -y android-sdk android-sdk-platform-tools android-sdk-build-tools && echo 'export ANDROID_HOME=/usr/lib/android-sdk' >> ~/.bashrc && echo 'export PATH=$ANDROID_HOME/bin:$PATH' >> ~/.bashrc && source ~/.bashrc && flutter doctor
```

---

## যাচাই করুন

```bash
# Android SDK আছে কিনা চেক করুন
echo $ANDROID_HOME

# এটি এরকম হওয়া উচিত:
# /usr/lib/android-sdk  অথবা
# /home/username/Android/sdk

# Flutter ডাক্তার চালান
flutter doctor

# আউটপুট হওয়া উচিত:
# [✓] Android toolchain - develop for Android devices
```

---

## সেটআপের পর APK বিল্ড করুন

```bash
cd /home/md-eyaseer-arafat/Apps/ai_smart_notes

# ক্লিন করুন
flutter clean

# পুনরায় পান
flutter pub get

# বিল্ড করুন
flutter build apk --release

# আউটপুট:
# build/app/outputs/flutter-apk/app-release.apk
```

---

## সাধারণ সমস্যা

### 1. Permission Denied Error
```bash
# সমাধান:
chmod +x $ANDROID_HOME/cmdline-tools/latest/bin/*
```

### 2. License Agreement Error
```bash
# সমাধান:
yes | sdkmanager --licenses
```

### 3. Build-tools Version Error
```bash
# তালিকা দেখুন:
sdkmanager --list

# ইনস্টল করুন:
sdkmanager "build-tools;34.0.0"
```

---

## দরকারি লিঙ্ক

- **Android SDK**: https://developer.android.com/studio
- **Command Line Tools**: https://developer.android.com/studio#command-tools
- **Flutter Setup**: https://flutter.dev/docs/get-started/install/linux
- **Android Guide**: https://developer.android.com/guide

---

## পরবর্তী ধাপ

1. Android SDK ইনস্টল করুন (উপরের যেকোনো পদ্ধতি ব্যবহার করুন)
2. `flutter doctor` চালান এবং সবুজ চেকমার্ক দেখুন
3. `flutter build apk --release` চালান
4. APK পাবেন: `build/app/outputs/flutter-apk/app-release.apk`

---

**সহায়তা লাগলে কমান্ড চালান:**
```bash
flutter doctor -v
```

এবং আউটপুট শেয়ার করুন।
