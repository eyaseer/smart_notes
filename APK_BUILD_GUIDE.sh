#!/bin/bash

# 🚀 AI Smart Notes - Flutter APK Build Complete Guide
# Release APK এবং AAB তৈরির জন্য সম্পূর্ণ স্টেপ-বাই-স্টেপ গাইড

echo "╔════════════════════════════════════════════════════════════════════════════╗"
echo "║                                                                            ║"
echo "║        🚀 AI SMART NOTES - FLUTTER APK BUILD GUIDE 🚀                     ║"
echo "║                  Release APK এবং AAB তৈরির গাইড                           ║"
echo "║                                                                            ║"
echo "╚════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

PROJECT_PATH="/home/md-eyaseer-arafat/Apps/ai_smart_notes"

print_section() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
}

print_step() {
    echo -e "${YELLOW}$1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# ============================================================================
# STEP 0: প্রি-রিকোয়ারমেন্ট চেক
# ============================================================================

print_section "STEP 0: প্রি-রিকোয়ারমেন্ট চেক করুন"

echo "আপনার মেশিনে নিচের জিনিস ইনস্টল আছে কি না চেক করুন:"
echo ""
echo "✓ Flutter SDK - https://flutter.dev/docs/get-started/install"
echo "✓ Dart SDK (Flutter এর সাথে আসে)"
echo "✓ Android SDK"
echo "✓ Android Studio অথবা CLI tools"
echo ""

print_step "কমান্ড দিয়ে চেক করুন:"
echo "  flutter --version"
echo "  dart --version"
echo "  android --version (অপশনাল)"
echo ""

# ============================================================================
# STEP 1: প্রজেক্ট ডিরেক্টরিতে যান
# ============================================================================

print_section "STEP 1: প্রজেক্ট ডিরেক্টরিতে নেভিগেট করুন"

print_step "Terminal/Command Prompt এ নিচের কমান্ড চালান:"
echo ""
echo "  cd $PROJECT_PATH"
echo ""
print_success "প্রজেক্ট পাথ: $PROJECT_PATH"
echo ""

# ============================================================================
# STEP 2: প্রজেক্ট ক্লিন করুন
# ============================================================================

print_section "STEP 2: প্রজেক্ট ক্লিন করুন (পুরনো বিল্ড রিমুভ করতে)"

print_step "কমান্ড:"
echo ""
echo "  flutter clean"
echo ""
echo "এই কমান্ড পুরনো বিল্ড ফাইলগুলো ডিলিট করবে।"
echo ""

# ============================================================================
# STEP 3: ডিপেন্ডেন্সি ইনস্টল করুন
# ============================================================================

print_section "STEP 3: সব ডিপেন্ডেন্সি ইনস্টল করুন"

print_step "কমান্ড:"
echo ""
echo "  flutter pub get"
echo ""
echo "এটি pubspec.yaml থেকে সব প্যাকেজ ডাউনলোড করবে।"
echo "সময় লাগবে: 2-5 মিনিট (ইন্টারনেট স্পীড উপর নির্ভর করে)"
echo ""

# ============================================================================
# STEP 4: Android Build Configure করুন
# ============================================================================

print_section "STEP 4: Android Build Configuration"

echo "Android SDK location সেট করুন (যদি না হয়):"
echo ""
echo "Option A: Android Studio থেকে"
echo "  • Android Studio খুলুন"
echo "  • SDK Manager এ যান"
echo "  • SDK Path নোট করুন"
echo ""
echo "Option B: Command Line থেকে"
echo "  Windows:"
echo "    setx ANDROID_SDK_ROOT \"C:\\Android\\sdk\""
echo "  Mac/Linux:"
echo "    export ANDROID_SDK_ROOT=\$HOME/Android/sdk"
echo ""

# ============================================================================
# STEP 5: API Key কনফিগার করুন (গুরুত্বপূর্ণ!)
# ============================================================================

print_section "STEP 5: Gemini API Key কনফিগার করুন"

echo "অ্যাপ সঠিকভাবে কাজ করার জন্য API key যোগ করতে হবে:"
echo ""
echo "File: lib/services/ai_service.dart"
echo ""
echo "Find this line:"
echo "  static const String _apiKey = 'YOUR_GEMINI_API_KEY_HERE';"
echo ""
echo "Replace with your actual API key from:"
echo "  https://aistudio.google.com/app/apikey"
echo ""
echo "Get FREE API key:"
echo "  1. Go to https://aistudio.google.com/app/apikey"
echo "  2. Click 'Create API Key'"
echo "  3. Copy the key"
echo "  4. Paste it in the code above"
echo ""

# ============================================================================
# STEP 6: APK Generate করুন
# ============================================================================

print_section "STEP 6: Release APK তৈরি করুন"

print_step "কমান্ড:"
echo ""
echo "  flutter build apk --release"
echo ""
echo "এই প্রসেস করবে:"
echo "  ✓ Dart কোড compile করবে"
echo "  ✓ Flutter framework বান্ডেল করবে"
echo "  ✓ Native libraries যোগ করবে"
echo "  ✓ APK সাইন করবে (debug key দিয়ে)"
echo "  ✓ Optimized release বিল্ড তৈরি করবে"
echo ""
echo "সময় লাগবে: 5-15 মিনিট (প্রথমবার বেশি সময় লাগতে পারে)"
echo ""

print_success "APK তৈরি হওয়ার পর ফাইল পাবেন এখানে:"
echo ""
echo "  📁 $PROJECT_PATH/build/app/outputs/flutter-apk/app-release.apk"
echo ""

# ============================================================================
# STEP 7: AAB তৈরি করুন (Google Play Store এর জন্য)
# ============================================================================

print_section "STEP 7: App Bundle (AAB) তৈরি করুন"

print_step "কমান্ড:"
echo ""
echo "  flutter build appbundle --release"
echo ""
echo "AAB ফাইল সুবিধা:"
echo "  ✓ Google Play Store optimize করে"
echo "  ✓ ছোট ডাউনলোড সাইজ ইউজারদের জন্য"
echo "  ✓ Automatic dynamic feature delivery"
echo "  ✓ Play Store এ এখন এটাই প্রয়োজন"
echo ""

print_success "AAB ফাইল পাবেন এখানে:"
echo ""
echo "  📁 $PROJECT_PATH/build/app/outputs/bundle/release/app-release.aab"
echo ""

# ============================================================================
# STEP 8: ফাইল ভেরিফাই করুন
# ============================================================================

print_section "STEP 8: তৈরি ফাইলগুলো ভেরিফাই করুন"

print_step "কমান্ড:"
echo ""
echo "  আপনার ফাইল এক্সপ্লোরারে যান:"
echo "    $PROJECT_PATH/build/app/outputs/"
echo ""
echo "আপনি দেখতে পাবেন:"
echo "  📁 flutter-apk/"
echo "     └── app-release.apk  (এই ফাইল স্মার্টফোনে ইনস্টল করবেন)"
echo ""
echo "  📁 bundle/release/"
echo "     └── app-release.aab  (Google Play Store এ আপলোড করবেন)"
echo ""

# ============================================================================
# STEP 9: APK Android ফোনে ইনস্টল করুন
# ============================================================================

print_section "STEP 9: APK Android ফোনে ইনস্টল করুন"

echo "পদ্ধতি 1: USB কেবল দিয়ে (বেশি নির্ভরযোগ্য)"
echo "─────────────────────────────────────────────"
echo ""
echo "প্রস্তুতি:"
echo "  1. আপনার Android ফোনে Developer Mode চালু করুন"
echo "     Settings → About Phone → Build Number (7 বার ট্যাপ করুন)"
echo ""
echo "  2. USB Debugging চালু করুন"
echo "     Settings → Developer Options → USB Debugging (ON)"
echo ""
echo "  3. USB কেবল দিয়ে ফোন পিসিতে কানেক্ট করুন"
echo ""
echo "  4. ফোনে পপআপ আসলে 'Allow' করুন"
echo ""
echo "ইনস্টল কমান্ড:"
echo ""
echo "  adb install -r $PROJECT_PATH/build/app/outputs/flutter-apk/app-release.apk"
echo ""
echo "অথবা সংক্ষিপ্ত:"
echo ""
echo "  cd $PROJECT_PATH"
echo "  adb install -r ./build/app/outputs/flutter-apk/app-release.apk"
echo ""
echo "ফ্ল্যাগ ব্যাখ্যা:"
echo "  -r = Replace existing app (পুরনো version replace করবে)"
echo ""

echo ""
echo "পদ্ধতি 2: ফাইল ট্রান্সফার দিয়ে (সহজ)"
echo "──────────────────────────────────"
echo ""
echo "  1. APK ফাইল কপি করুন ফোনে (Gmail, Drive, বা USB)"
echo "  2. ফোনে ফাইল খুলুন"
echo "  3. 'Install' ট্যাপ করুন"
echo "  4. সম্পন্ন!"
echo ""

# ============================================================================
# STEP 10: Google Play Store এ আপলোড করুন
# ============================================================================

print_section "STEP 10: Google Play Store এ আপলোড করুন"

echo "স্টেপ-বাই-স্টেপ গাইড:"
echo ""
echo "1. Google Play Console তে সাইন ইন করুন"
echo "   https://play.google.com/console"
echo ""
echo "2. নতুন অ্যাপ তৈরি করুন"
echo "   → Create app → Fill details → Create"
echo ""
echo "3. App name এবং Default language সেট করুন"
echo "   Example:"
echo "     Name: AI Smart Notes"
echo "     Type: App"
echo "     Default language: English"
echo ""
echo "4. সব সেকশন ফিল করুন (বামের মেনুতে):"
echo "   ✓ Listing (App details)"
echo "   ✓ Content rating (Form fill করুন)"
echo "   ✓ Pricing & distribution"
echo ""
echo "5. Release section এ যান"
echo "   → Create new release → Set version"
echo ""
echo "6. AAB ফাইল আপলোড করুন"
echo "   Upload file → browse →"
echo "   $PROJECT_PATH/build/app/outputs/bundle/release/app-release.aab"
echo ""
echo "7. Release notes যোগ করুন"
echo "   Example:"
echo "     Version 1.0.0 - Initial Release"
echo "     ✓ Notes management"
echo "     ✓ AI features"
echo "     ✓ Screenshot editor"
echo ""
echo "8. 'Review' → 'Start rollout to production'"
echo ""
echo "9. অপেক্ষা করুন (সাধারণত 2-4 ঘণ্টা review লাগে)"
echo ""

# ============================================================================
# Complete Commands Summary
# ============================================================================

print_section "সম্পূর্ণ কমান্ড লিস্ট (কপি-পেস্ট করে চালান)"

echo "📋 একটি একটি করে কমান্ড চালান:"
echo ""
cat << 'EOF'
# 1. প্রজেক্টে যান
cd /home/md-eyaseer-arafat/Apps/ai_smart_notes

# 2. পুরনো বিল্ড ক্লিন করুন
flutter clean

# 3. ডিপেন্ডেন্সি ইনস্টল করুন
flutter pub get

# 4. Gemini API Key যোগ করুন (আগে ফাইল এডিট করুন!)
# Edit: lib/services/ai_service.dart
# Replace: YOUR_GEMINI_API_KEY_HERE with actual key

# 5. Release APK তৈরি করুন
flutter build apk --release

# 6. App Bundle (AAB) তৈরি করুন
flutter build appbundle --release

# 7. ফাইল লোকেশন চেক করুন
ls -lh ./build/app/outputs/flutter-apk/app-release.apk
ls -lh ./build/app/outputs/bundle/release/app-release.aab

# 8. APK ইনস্টল করুন (ফোন কানেক্ট করে)
adb install -r ./build/app/outputs/flutter-apk/app-release.apk
EOF

echo ""

# ============================================================================
# File Paths Summary
# ============================================================================

print_section "📁 গুরুত্বপূর্ণ ফাইল পাথ"

cat << EOF
প্রজেক্ট ডিরেক্টরি:
  $PROJECT_PATH

Release APK:
  $PROJECT_PATH/build/app/outputs/flutter-apk/app-release.apk

App Bundle (AAB):
  $PROJECT_PATH/build/app/outputs/bundle/release/app-release.aab

Source Files:
  $PROJECT_PATH/lib/

Configuration:
  $PROJECT_PATH/pubspec.yaml
  $PROJECT_PATH/lib/services/ai_service.dart (API Key এখানে)

Android Settings (প্রথমবার flutter run এর পর তৈরি হবে):
  $PROJECT_PATH/android/app/build.gradle
  $PROJECT_PATH/android/app/src/main/AndroidManifest.xml
EOF

echo ""

# ============================================================================
# Troubleshooting
# ============================================================================

print_section "সমস্যা সমাধান"

echo "❌ 'flutter' command not found"
echo "  ✓ Flutter ইনস্টল করুন: https://flutter.dev/docs/get-started/install"
echo "  ✓ PATH এ যোগ করুন"
echo ""

echo "❌ Android SDK not found"
echo "  ✓ Android Studio ডাউনলোড করুন"
echo "  ✓ SDK Manager থেকে SDK ইনস্টল করুন"
echo "  ✓ ANDROID_SDK_ROOT সেট করুন"
echo ""

echo "❌ Build fails"
echo "  ✓ flutter clean করুন"
echo "  ✓ flutter pub get চালান"
echo "  ✓ Flutter update করুন: flutter upgrade"
echo ""

echo "❌ API request fails"
echo "  ✓ Gemini API key সঠিক কি না চেক করুন"
echo "  ✓ Internet কানেকশন চেক করুন"
echo "  ✓ API billing enable করুন"
echo ""

# ============================================================================
# Final Checklist
# ============================================================================

print_section "✅ চূড়ান্ত চেকলিস্ট"

cat << EOF
BUILD করার আগে নিশ্চিত করুন:

□ Flutter installed and in PATH
  Command: flutter --version

□ Android SDK installed
  Command: sdkmanager --list

□ Gemini API key obtained
  From: https://aistudio.google.com/app/apikey

□ API key added to code
  File: lib/services/ai_service.dart

□ pubspec.yaml valid
  No syntax errors

□ Android phone or emulator ready
  For testing

□ Google Play Console account created
  For Play Store upload

□ All dependencies resolve
  Command: flutter pub get
EOF

echo ""

# ============================================================================
# Success Message
# ============================================================================

print_success "আপনি এখন APK বিল্ড করতে প্রস্তুত!"
echo ""
echo "পরবর্তী ধাপ:"
echo "  1. উপরের কমান্ডগুলো একটি একটি করে চালান"
echo "  2. প্রতিটি ধাপে সাফল্য বার্তা দেখুন"
echo "  3. APK এবং AAB ফাইল পরিশোধ করুন"
echo "  4. APK ফোনে ইনস্টল করুন অথবা Play Store এ আপলোড করুন"
echo ""
echo "সাহায্য লাগলে readme.md দেখুন!"
echo ""
echo "Happy Building! 🚀"
