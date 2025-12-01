#!/bin/bash
# Smart Notes - Quick Commands Script

echo "🚀 Smart Notes - Development Commands"
echo "========================================"
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

PROJECT_PATH="/home/md-eyaseer-arafat/Apps/ai_smart_notes"

# Function to print section
print_section() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Commands
print_section "SETUP COMMANDS"
echo "1. Install dependencies:"
echo "   flutter pub get"
echo ""
echo "2. Get Flutter version:"
echo "   flutter --version"
echo ""

print_section "DEVELOPMENT COMMANDS"
echo "1. Run app in debug mode:"
echo "   flutter run"
echo ""
echo "2. Run on specific device:"
echo "   flutter run -d [device_id]"
echo ""
echo "3. Run with verbose output:"
echo "   flutter run -v"
echo ""
echo "4. Run with hot reload disabled:"
echo "   flutter run --no-fast-start"
echo ""

print_section "BUILD COMMANDS"
echo "1. Build APK (Release):"
echo "   flutter build apk --release"
echo ""
echo "2. Build App Bundle (for Play Store):"
echo "   flutter build appbundle --release"
echo ""
echo "3. Build APK (Debug):"
echo "   flutter build apk"
echo ""
echo "4. List available devices:"
echo "   flutter devices"
echo ""

print_section "CLEANING & MAINTENANCE"
echo "1. Clean build:"
echo "   flutter clean"
echo ""
echo "2. Get dependencies again:"
echo "   flutter pub get"
echo ""
echo "3. Upgrade packages:"
echo "   flutter pub upgrade"
echo ""
echo "4. Analyze code:"
echo "   flutter analyze"
echo ""
echo "5. Format code:"
echo "   dart format lib/"
echo ""

print_section "TESTING COMMANDS"
echo "1. Run all tests:"
echo "   flutter test"
echo ""
echo "2. Run specific test file:"
echo "   flutter test test/widget_test.dart"
echo ""
echo "3. Run tests with coverage:"
echo "   flutter test --coverage"
echo ""

print_section "IMPORTANT NOTES"
echo "✓ No API keys required - completely offline!"
echo "✓ Run 'flutter pub get' before first build"
echo "✓ Make sure Flutter SDK is installed and in PATH"
echo "✓ For APK build, Android SDK must be installed"
echo ""

print_section "PROJECT STRUCTURE"
echo "📁 Project Location: $PROJECT_PATH"
echo "📁 Main Entry: lib/main.dart"
echo "📁 Screens: lib/screens/"
echo "📁 Services: lib/services/"
echo "📁 Widgets: lib/widgets/"
echo "📁 Models: lib/models/"
echo "📁 Utils: lib/utils/"
echo ""

print_section "USEFUL LINKS"
echo "Flutter Docs: https://flutter.dev/docs"
echo "Dart Docs: https://dart.dev/guides"
echo "Hive Database: https://docs.hivedb.dev/"
echo ""

print_section "NEXT STEPS"
echo "1. cd $PROJECT_PATH"
echo "2. flutter pub get"
echo "3. flutter run"
echo "4. Build: flutter build apk --release"
echo ""

echo -e "${GREEN}✓ Ready to develop! Happy coding!${NC}"
