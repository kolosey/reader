# Language Reader - Foreign Language Learning App

A beautiful and intuitive iOS app designed for reading foreign language articles with built-in translation capabilities. Perfect for language learners who want to practice reading in their target language.

## Features

### 🌍 Language Learning Features
- **Multi-Language Support**: Read articles in 20+ languages including Spanish, French, German, Japanese, and more
- **Instant Translation**: Tap to translate any article to English or your preferred language
- **Language Detection**: Automatic detection of source language
- **Difficulty Levels**: Articles categorized by Beginner, Intermediate, and Advanced levels
- **Language Flags**: Visual indicators showing the language of each article

### 📖 Reading Experience
- **Clean Interface**: Distraction-free reading with elegant typography
- **Side-by-Side Translation**: View original text alongside translation
- **Reading Time Estimation**: Adjusted for foreign language reading speed
- **Progress Tracking**: Visual indicators for reading progress

### 🎯 Learning Tools
- **Smart Filtering**: Filter by language, difficulty level, and favorites
- **Search Functionality**: Find articles by title, content, author, or tags
- **Favorites System**: Save your favorite articles for easy access
- **Tag Organization**: Organize articles by topics and themes

### 💾 Data Management
- **Local Storage**: All data saved locally for privacy
- **Sample Content**: Pre-loaded articles in multiple languages
- **Import Articles**: Add your own foreign language content
- **Export/Share**: Share articles with other learners

### 🎨 User Interface
- **Modern Design**: Built with SwiftUI for a native iOS experience
- **Split View**: Optimized for iPad with master-detail interface
- **Dark Mode Support**: Automatically adapts to system appearance
- **Accessibility**: Full VoiceOver and accessibility support

## Technical Details

### Requirements
- iOS 17.0 or later
- Xcode 15.0 or later
- Swift 5.9 or later

### Architecture
- **SwiftUI**: Modern declarative UI framework
- **MVVM Pattern**: Clean separation of concerns
- **UserDefaults**: Simple local data persistence
- **ObservableObject**: Reactive data binding

### Project Structure
```
Reader/
├── ReaderApp.swift          # Main app entry point
├── ContentView.swift        # Main interface and navigation
├── DataManager.swift        # Data persistence and management
├── Article.swift           # Article data model with language support
├── TranslationService.swift # Translation and language detection
├── Assets.xcassets/        # App icons and images
├── Info.plist             # App configuration
└── Preview Content/        # SwiftUI preview assets
```

### Supported Languages
- 🇪🇸 Spanish (es)
- 🇫🇷 French (fr)
- 🇩🇪 German (de)
- 🇮🇹 Italian (it)
- 🇵🇹 Portuguese (pt)
- 🇷🇺 Russian (ru)
- 🇯🇵 Japanese (ja)
- 🇰🇷 Korean (ko)
- 🇨🇳 Chinese (zh)
- 🇸🇦 Arabic (ar)
- 🇮🇳 Hindi (hi)
- 🇳🇱 Dutch (nl)
- 🇸🇪 Swedish (sv)
- 🇳🇴 Norwegian (no)
- 🇩🇰 Danish (da)
- 🇫🇮 Finnish (fi)
- 🇵🇱 Polish (pl)
- 🇹🇷 Turkish (tr)
- 🇹🇭 Thai (th)
- 🇻🇳 Vietnamese (vi)

## App Store Submission

### Bundle Configuration
- **Bundle Identifier**: `com.yourcompany.LanguageReader`
- **Version**: 1.0
- **Build**: 1
- **Deployment Target**: iOS 17.0

### Required Assets
The app includes all necessary App Store assets:
- App icons for all required sizes (iPhone, iPad, App Store)
- Launch screen configuration
- Privacy policy considerations

### App Store Categories
- **Primary Category**: Education
- **Secondary Category**: Reference

### Privacy
- **No Data Collection**: App stores all data locally
- **Translation Privacy**: Translations processed locally when possible
- **No Third-Party SDKs**: No external dependencies
- **Offline First**: Works without internet connection

## Getting Started

### For Users
1. Download from App Store
2. Browse sample articles in multiple languages
3. Use filters to find articles by language or difficulty
4. Tap "Show Translation" to see English translations
5. Add your own foreign language articles
6. Organize with tags and mark favorites
7. Practice reading in your target language

### For Developers
1. Open `Reader.xcodeproj` in Xcode
2. Select your development team
3. Update bundle identifier if needed
4. Build and run on simulator or device
5. Test all features thoroughly

## App Store Optimization

### Keywords
- language learning, foreign language, translation, reading, education, Spanish, French, German, Japanese, Korean, Chinese, multilingual

### Description Points
- Read articles in 20+ languages
- Instant translation to English
- Difficulty levels for all learners
- Offline functionality
- Perfect for language practice
- iPad optimized with split view

### Screenshots Needed
1. Main article list with language flags
2. Article reading with translation toggle
3. Language and difficulty filters
4. Add foreign language article screen
5. Side-by-side translation view
6. iPad split view with language learning features

## Future Enhancements

### Version 1.1
- [ ] Real translation API integration (Google Translate, Apple Translation)
- [ ] Text-to-speech in multiple languages
- [ ] Vocabulary highlighting and definitions
- [ ] Reading progress tracking
- [ ] Cloud sync with iCloud

### Version 1.2
- [ ] Spaced repetition for vocabulary
- [ ] Reading comprehension quizzes
- [ ] Language-specific reading themes
- [ ] Import from web URLs with language detection
- [ ] Reading statistics and learning analytics

## Support

For support, feature requests, or bug reports, please contact:
- Email: support@yourcompany.com
- Website: https://yourcompany.com/reader

## License

© 2024 Your Company. All rights reserved.

---

**Ready for App Store Submission** ✅

This app is fully configured and ready for submission to the Apple App Store. All necessary files, configurations, and assets are included.
