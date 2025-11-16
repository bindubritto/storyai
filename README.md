# StoryAI - Flutter Mobile App

A modern Flutter mobile application (Android & iOS) built with Material Design 3 standards, featuring a beautiful story generation interface.

## Features

- ✅ Modern Material Design 3 UI
- ✅ Native Android & iOS mobile app
- ✅ Beautiful gradient design with interactive elements
- ✅ Child's name input and emotion selection
- ✅ Responsive design optimized for mobile devices
- ✅ Clean architecture
- ✅ Proper app configuration for both platforms

## Prerequisites

Before running this app, make sure you have the following installed:

### Flutter SDK
1. Install Flutter SDK from [flutter.dev](https://flutter.dev/docs/get-started/install)
2. Verify installation by running:
   ```bash
   flutter doctor
   ```

### Platform-specific Requirements

#### Android Development
1. **Android Studio** (already installed)
   - Open Android Studio
   - Go through the setup wizard
   - Install Android SDK (API level 21 or higher)
   - Install Android SDK Platform-Tools
   - Accept Android licenses: `flutter doctor --android-licenses`

2. **Create Android Virtual Device (AVD)**
   - Open Android Studio
   - Go to Tools → Device Manager
   - Click "Create Device"
   - Select a device (e.g., Pixel 5)
   - Download and select a system image (e.g., Android 13)
   - Finish setup

#### iOS Development (macOS only)
1. **Install Xcode**
   - Open App Store (should be opening automatically)
   - Search for "Xcode" and install (large download, ~15GB)
   - After installation, open Xcode and accept license agreements

2. **Configure Xcode**
   ```bash
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   sudo xcodebuild -runFirstLaunch
   ```

3. **Install CocoaPods**
   ```bash
   sudo gem install cocoapods
   ```

4. **Install iOS Dependencies**
   ```bash
   cd ios
   pod install
   cd ..
   ```

## Getting Started

### 1. Clone the Repository
```bash
git clone <your-repo-url>
cd storyai
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Set Up Mobile Development

#### Android Setup:
1. **Configure Android SDK** (if not already done):
   ```bash
   # Accept Android licenses
   flutter doctor --android-licenses
   ```

2. **Check available devices**:
   ```bash
   flutter devices
   ```

3. **Run on Android**:
   ```bash
   # List available devices
   flutter devices
   
   # Run on specific device/emulator
   flutter run -d <device-id>
   
   # Or just run (will use first available device)
   flutter run
   ```

#### iOS Setup:
1. **Install CocoaPods dependencies**:
   ```bash
   cd ios
   pod install
   cd ..
   ```

2. **Open iOS Simulator**:
   ```bash
   open -a Simulator
   ```

3. **Run on iOS**:
   ```bash
   flutter run -d ios
   ```

### 4. Build for Production

#### Android APK:
```bash
flutter build apk --release
```

#### iOS App:
```bash
flutter build ios --release
```

## Project Structure

```
storyai/
├── android/                 # Android-specific files
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml
│   │   │   ├── kotlin/
│   │   │   └── res/
│   │   └── build.gradle
│   └── build.gradle
├── ios/                     # iOS-specific files
│   ├── Runner/
│   │   ├── Info.plist
│   │   ├── AppDelegate.swift
│   │   └── AppDelegate.m
│   └── local.properties
├── lib/                     # Dart source code
│   └── main.dart           # Main application entry point
├── pubspec.yaml            # Dependencies and metadata
└── README.md              # This file
```

## Key Dependencies

- **flutter**: The Flutter SDK
- **cupertino_icons**: iOS-style icons
- **material_color_utilities**: Material Design 3 color utilities
- **flutter_lints**: Code analysis and linting

## App Features

### Home Input Screen
- Beautiful gradient card design (purple to blue)
- Child's name input field
- Emotion selection buttons (Happy, Sad, Curious, Excited, Tired)
- Interactive emotion buttons with visual feedback
- Generate story button with gradient styling
- Form validation for name and emotion selection
- Responsive layout optimized for mobile screens

### Architecture
- Stateless widgets for better performance
- Proper separation of concerns
- Clean, readable code structure
- Modern Flutter best practices

## Development Guidelines

### Code Style
- Follow Flutter's official style guide
- Use meaningful variable and function names
- Add comments for complex logic
- Keep widgets small and focused

### Testing
Run tests with:
```bash
flutter test
```

### Linting
Check code quality with:
```bash
flutter analyze
```

## Troubleshooting

### Common Issues

1. **Flutter doctor issues**: Run `flutter doctor` and fix any reported issues
2. **Build failures**: Clean and rebuild:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```
3. **iOS build issues**: Make sure Xcode is up to date and run:
   ```bash
   cd ios && pod install && cd ..
   ```

### Getting Help
- Check [Flutter documentation](https://flutter.dev/docs)
- Visit [Flutter community](https://flutter.dev/community)
- Search [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Commit changes: `git commit -m 'Add feature'`
4. Push to branch: `git push origin feature-name`
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contact

For questions or support, please open an issue in the repository.

---

**Happy coding! 🚀**
