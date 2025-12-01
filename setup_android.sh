#!/bin/bash

# Android SDK Setup Script for Ubuntu/Debian
# এই স্ক্রিপ্ট Android SDK সেটআপ করবে

echo ""
echo "╔═══════════════════════════════════════════════════════════════════╗"
echo "║         Android SDK Setup Script for Flutter Development          ║"
echo "║                     Android SDK সেটআপ স্ক্রিপ্ট                  ║"
echo "╚═══════════════════════════════════════════════════════════════════╝"
echo ""

# রঙ
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}Step 1: অ্যাপডেট করছি...${NC}"
sudo apt update

echo ""
echo -e "${BLUE}Step 2: Android SDK প্যাকেজ ইনস্টল করছি...${NC}"
sudo apt install -y android-sdk android-sdk-platform-tools android-sdk-build-tools

echo ""
echo -e "${BLUE}Step 3: ANDROID_HOME এনভায়রনমেন্ট ভেরিয়েবল সেট করছি...${NC}"

# Check if already set
if grep -q "export ANDROID_HOME" ~/.bashrc; then
    echo -e "${YELLOW}ANDROID_HOME already set in ~/.bashrc${NC}"
else
    echo 'export ANDROID_HOME=/usr/lib/android-sdk' >> ~/.bashrc
    echo 'export PATH=$ANDROID_HOME/bin:$PATH' >> ~/.bashrc
    echo -e "${GREEN}✓ ANDROID_HOME added to ~/.bashrc${NC}"
fi

# Load the new environment
source ~/.bashrc

echo ""
echo -e "${BLUE}Step 4: যাচাই করছি...${NC}"
echo ""
echo "ANDROID_HOME value:"
echo $ANDROID_HOME
echo ""

echo "Flutter doctor output:"
echo ""
flutter doctor -v 2>&1 | grep -A 5 "Android toolchain"

echo ""
echo "╔═══════════════════════════════════════════════════════════════════╗"

if [ -d "$ANDROID_HOME" ]; then
    echo -e "${GREEN}✓ সফল! Android SDK সঠিকভাবে ইনস্টল হয়েছে${NC}"
    echo ""
    echo "এখন APK বিল্ড করতে পারেন:"
    echo "  cd /home/md-eyaseer-arafat/Apps/ai_smart_notes"
    echo "  flutter build apk --release"
else
    echo -e "${RED}✗ সমস্যা হয়েছে। ANDROID_HOME সেট হয়নি${NC}"
    echo ""
    echo "ম্যানুয়াল সেটআপ:"
    echo "  https://developer.android.com/studio"
fi

echo "╚═══════════════════════════════════════════════════════════════════╝"
echo ""
