# StoryAI - Flutter App

A modern Flutter application built with Material Design 3 standards, featuring a beautiful Hello World screen.

## Features

- ✅ Modern Material Design 3 UI
- ✅ Cross-platform support (Android & iOS)
- ✅ Responsive design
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

#### Android
- Android Studio or VS Code with Flutter extension
- Android SDK (API level 21 or higher)
- Android device or emulator

#### iOS (macOS only)
- Xcode (latest version)
- iOS Simulator or physical iOS device
- CocoaPods: `sudo gem install cocoapods`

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

### 3. Run the App

#### For Android:
```bash
flutter run
```
Or specify a device:
```bash
flutter run -d android
```

#### For iOS:
```bash
flutter run -d ios
```

#### For Web:
```bash
flutter run -d web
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

### Hello World Screen
- Clean, modern Material Design 3 interface
- Responsive layout that works on all screen sizes
- Interactive button with snackbar feedback
- Proper theming with dynamic colors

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
