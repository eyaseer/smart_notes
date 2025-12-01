# Android Studio সম্পূর্ণ সেটআপ গাইড

## ধাপ ১: Android Studio ডাউনলোড করুন

```bash
# Option A: ওয়েবসাইট থেকে ডাউনলোড করুন
https://developer.android.com/studio

# Option B: কমান্ড লাইনে (Snap ব্যবহার করে - সবচেয়ে সহজ)
sudo snap install android-studio --classic
```

---

## ধাপ ২: ইনস্টল করুন (ওয়েবসাইট থেকে ডাউনলোড করলে)

```bash
# ডাউনলোড করার পর এক্সট্রাক্ট করুন
cd ~/Downloads
tar -xzf android-studio-*.tar.gz

# সরান (অপশনাল)
mv android-studio ~/

# চালান
~/android-studio/bin/studio.sh
```

---

## ধাপ ৩: প্রথম চালানোর সময়

Android Studio প্রথমবার খুলবে তখন:

1. **Welcome Screen** দেখবেন
2. **Next** ক্লিক করুন
3. **Standard** ইনস্টলেশন বেছে নিন
4. **Android SDK** এবং **Android Virtual Device** অপশন অন
5. **Next** এবং **Finish** ক্লিক করুন

Android Studio স্বয়ংক্রিয়ভাবে:
- Android SDK ডাউনলোড করবে
- Platform tools ইনস্টল করবে
- Build tools সেটআপ করবে
- ANDROID_HOME সেট করবে

---

## ধাপ ৪: পরিবেশ ভেরিয়েবল যাচাই করুন

```bash
# Android Studio ইনস্টলেশনের পর:
echo $ANDROID_HOME

# আউটপুট হওয়া উচিত:
# /home/username/Android/sdk (বা অনুরূপ)

# যদি খালি থাকে, ম্যানুয়ালি সেট করুন:
echo 'export ANDROID_HOME=$HOME/Android/sdk' >> ~/.bashrc
echo 'export PATH=$ANDROID_HOME/platform-tools:$PATH' >> ~/.bashrc
source ~/.bashrc
```

---

## ধাপ ৫: Flutter এবং Gradle সংযোগ করুন

```bash
# Flutter SDK পাথ Android Studio এ যোগ করুন
# Android Studio → File → Settings → Plugins
# Search: "Flutter"
# Install → Restart

# বা কমান্ড লাইনে:
flutter config --android-studio-dir=$HOME/android-studio
```

---

## ধাপ ৬: যাচাই করুন

```bash
flutter doctor

# আউটপুট হওয়া উচিত:
# [✓] Flutter
# [✓] Android toolchain
# [✓] Chrome
# [✓] Linux toolchain
```

---

## ধাপ ৭: এখন APK বিল্ড করুন

```bash
cd /home/md-eyaseer-arafat/Apps/ai_smart_notes

flutter clean
flutter pub get
flutter build apk --release

# আউটপুট:
# build/app/outputs/flutter-apk/app-release.apk
```

---

## দ্রুত কমান্ড (Snap থেকে)

যদি Snap ব্যবহার করতে চান সবচেয়ে দ্রুত:

```bash
sudo snap install android-studio --classic
source ~/.bashrc  # কম্পিউটার রিস্টার্ট করুন অথবা এটি চালান
flutter doctor    # যাচাই করুন
```

---

## সমস্যা সমাধান

### সমস্যা 1: ANDROID_HOME সেট হয়নি

```bash
# খুঁজুন SDK পাথ:
find ~ -name "platforms" -type d 2>/dev/null | grep android

# সেট করুন (ফলাফল অনুযায়ী):
export ANDROID_HOME=/path/to/Android/sdk
echo 'export ANDROID_HOME=/path/to/Android/sdk' >> ~/.bashrc
```

### সমস্যা 2: Gradle সমস্যা

```bash
cd /home/md-eyaseer-arafat/Apps/ai_smart_notes
./gradlew --version  # যাচাই করুন
```

### সমস্যা 3: Java সংস্করণ

```bash
java -version
# Java 11 বা তার উপরে প্রয়োজন
```

---

## দ্রুত সেটআপ (সব কমান্ড এক সাথে)

```bash
# Snap থেকে Android Studio ইনস্টল করুন
sudo snap install android-studio --classic

# অপেক্ষা করুন ৫-১০ মিনিট...

# তারপর পরিবেশ সেটআপ
export ANDROID_HOME=$HOME/Android/sdk
echo 'export ANDROID_HOME=$HOME/Android/sdk' >> ~/.bashrc
source ~/.bashrc

# যাচাই করুন
flutter doctor

# বিল্ড করুন
cd /home/md-eyaseer-arafat/Apps/ai_smart_notes
flutter build apk --release
```

---

## দরকারি লিঙ্ক

- **Android Studio**: https://developer.android.com/studio
- **Flutter Setup**: https://flutter.dev/docs/get-started/install/linux
- **Android SDK**: https://developer.android.com/studio/releases/build-tools
- **Gradle**: https://gradle.org/releases/

---

## সময় সারণী

| কাজ | সময় |
|-----|------|
| Android Studio ডাউনলোড | ১৫-২০ মিনিট |
| Android Studio ইনস্টল | ১০-১৫ মিনিট |
| SDK সেটআপ | ৫-১০ মিনিট |
| Flutter সংযোগ | ২-৩ মিনিট |
| APK বিল্ড | ৫-১০ মিনিট |
| **মোট** | **৪০-৬০ মিনিট** |

---

**সবকিছু শেষ হলে, আপনার APK পাবেন:**
```
/home/md-eyaseer-arafat/Apps/ai_smart_notes/build/app/outputs/flutter-apk/app-release.apk
```

এটি যেকোনো Android ফোনে ইনস্টল করতে পারবেন! 🎉
