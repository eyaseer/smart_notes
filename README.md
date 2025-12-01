# Smart Notes - Flutter Application
## A simple, clean notes app for easy note-taking and management

## Project Overview

This is a complete Flutter application for creating, managing, and enhancing notes using Google's Gemini AI API. The app supports local storage, screenshot editing, text beautification, and more.

## Project Structure

```
lib/
├── main.dart                    # Main entry point
├── models/
│   └── note_model.dart         # Note data model
├── screens/
│   ├── home_screen.dart        # Main notes list view
│   ├── add_note_screen.dart    # Create new note
│   ├── view_note_screen.dart   # View note details
│   └── edit_note_screen.dart   # Edit existing note
├── widgets/
│   ├── note_card.dart          # Reusable note card widget
│   ├── app_button.dart         # Custom button widget
│   └── input_field.dart        # Custom text input widget
├── services/
│   ├── database_service.dart   # Hive database operations
│   ├── ai_service.dart         # Gemini AI integration
│   └── screenshot_editor.dart  # Image editing service
└── utils/
    ├── colors.dart             # Color constants
    ├── styles.dart             # Style constants
    └── helpers.dart            # Utility helper functions

assets/
├── icons/                      # App icons
└── images/                     # App images
```

## Features

### 1. Notes Management
- ✅ Create notes with title and content
- ✅ Edit existing notes
- ✅ Delete notes with confirmation
- ✅ Pin/unpin important notes
- ✅ Search notes by title or content
- ✅ Filter notes by creation date
- ✅ Add tags to notes
- ✅ Attach files and images

### 2. Additional Features
- ✅ Add tags to organize notes
- ✅ Attach images to notes
- ✅ View note metadata (creation date, update date)
- ✅ Search and filter notes efficiently

### 3. Screenshot Editor
- ✅ Crop images
- ✅ Draw and highlight on images
- ✅ Blur sensitive information
- ✅ Add shapes (rectangles, circles)
- ✅ Rotate and resize images
- ✅ Apply filters (grayscale, brightness)

### 4. UI Features
- ✅ Material 3 design
- ✅ Light/Dark mode support
- ✅ Grid and List view toggle
- ✅ Smooth animations
- ✅ Responsive layout
- ✅ Clean, modern interface

### 5. Database
- ✅ Local storage using Hive
- ✅ Persistent data storage
- ✅ Fast CRUD operations
- ✅ Search and filter capabilities

## Installation & Setup

### Prerequisites
- Flutter SDK (≥3.0.0)
- Dart (≥3.0.0)
- Android Studio or Xcode

### Step 1: Get Flutter
If you don't have Flutter installed:
```bash
# Download from https://flutter.dev/docs/get-started/install
# Add Flutter to your PATH
```

### Step 2: Clone/Navigate to Project
```bash
cd /home/md-eyaseer-arafat/Apps/ai_smart_notes
```

### Step 3: Install Dependencies
```bash
flutter pub get
```

### Step 4: Run the App (No API Key Configuration Needed!)
```bash
flutter run
```

## Build Instructions

### Debug Build
```bash
flutter run -d android
```

### Release APK Build
```bash
flutter build apk --release
```

The APK will be generated at:
```
build/app/outputs/flutter-apk/app-release.apk
```

### Release App Bundle (for Google Play Store)
```bash
flutter build appbundle --release
```

## Dependencies

The project uses the following key packages:

| Package | Purpose |
|---------|---------|
| `http` | HTTP requests for AI API |
| `hive` | Local database storage |
| `hive_flutter` | Hive Flutter integration |
| `path_provider` | File system path access |
| `image_picker` | Pick images from gallery/camera |
| `image` | Image processing and editing |
| `google_fonts` | Google Fonts typography |
| `pdf` | PDF generation |
| `intl` | Date/time formatting |

## API Configuration

### Gemini API Setup

The app uses Google's Gemini 1.5 Flash API. To use the AI features:

1. Get your API key from [Google AI Studio](https://aistudio.google.com/app/apikey)
2. Update `lib/services/ai_service.dart`:

```dart
static const String _apiKey = 'your-api-key-here';
```

### Available AI Methods

```dart
// In any screen, use the AIService:
final aiService = AIService();

// Summarize text
String summary = await aiService.summarizeText(text);

// Beautify grammar
String beautified = await aiService.beautifyText(text);

// Generate study notes
String studyNotes = await aiService.studyNotes(text);

// Rewrite professionally
String rewritten = await aiService.rewriteText(text);

// Extract text from image
String textFromImage = await aiService.extractFromImage(imageBytes);
```

## Database Schema

Notes are stored with the following structure:

```dart
{
  'id': String,              // Unique identifier
  'title': String,           // Note title
  'content': String,         // Note content
  'createdAt': DateTime,     // Creation timestamp
  'updatedAt': DateTime,     // Last update timestamp
  'isPinned': bool,          // Pin status
  'attachments': List<String>, // File paths
  'color': String,           // Optional color tag
  'tags': List<String>,      // Note tags
}
```

## File Organization Rules

- **Single Responsibility**: Each file has one purpose
- **Reusable Components**: All widgets are in `widgets/` folder
- **Clean Architecture**: Services, models, and UI are separated
- **Comments**: Code includes explanatory comments
- **No Deprecated APIs**: Uses latest Flutter APIs

## Theme Management

The app supports system theme preference with manual override:

### Light Theme
- Primary: Indigo (#6366F1)
- Background: Light Gray (#F8F9FA)
- Text: Dark Gray (#1F2937)

### Dark Theme
- Primary: Light Indigo (#818CF8)
- Background: Dark Gray (#1F2937)
- Text: Light Gray (#F9FAFB)

Switch themes in:
- System settings (default)
- App settings menu (to be implemented)

## Troubleshooting

### Issue: "API key not found"
**Solution**: Update your API key in `lib/services/ai_service.dart`

### Issue: "Hive database not initialized"
**Solution**: Ensure `DatabaseService.init()` is called in `main.dart` before running the app

### Issue: "Image picker not working"
**Solution**: 
- Android: Check permissions in `android/app/src/main/AndroidManifest.xml`
- iOS: Check permissions in `ios/Runner/Info.plist`

### Issue: Build errors
**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

## Development Notes

### Adding New Features

1. **New Screen**: Create file in `lib/screens/`, add route in `main.dart`
2. **New Widget**: Create file in `lib/widgets/`, import where needed
3. **New Service**: Create file in `lib/services/`, inject into screens
4. **New Utility**: Add to appropriate file in `lib/utils/`

### Code Style

- Use Material 3 components
- Follow Dart naming conventions
- Add comments for complex logic
- Keep methods focused and small
- Use const constructors where possible

## Performance Tips

1. Use `ListView.builder` for long lists
2. Lazy load data when possible
3. Cache API responses
4. Limit image resolution for storage
5. Use Hive's indexing for faster queries

## Future Enhancements

- Cloud backup with Firebase
- Collaborative notes editing
- Voice notes transcription
- Integration with calendar
- Note templates
- Export to various formats
- Offline AI processing

## Support

For issues or questions:
1. Check the troubleshooting section
2. Review API documentation
3. Check Flutter community forums
4. Review code comments

## License

This project is open source and available under the MIT License.

## Created By

AI Smart Notes - A student-friendly note-taking application built with Flutter.

---

**Last Updated**: December 2024
# smart_notes
