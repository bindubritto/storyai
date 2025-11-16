# Mobile Development Setup Guide

This guide will help you set up your environment to run the StoryAI app on Android and iOS devices.

## Quick Start Checklist

- [ ] Android Studio installed and configured
- [ ] Android SDK installed
- [ ] Android emulator created
- [ ] Xcode installed (for iOS)
- [ ] CocoaPods installed
- [ ] iOS dependencies installed

---

## Android Setup

### Step 1: Configure Android Studio

1. **Open Android Studio** (should already be open)
2. **Complete the Setup Wizard**:
   - If this is your first time, follow the setup wizard
   - Install Android SDK (API level 21 or higher recommended)
   - Install Android SDK Platform-Tools
   - Install Android SDK Build-Tools

### Step 2: Accept Android Licenses

Open terminal and run:
```bash
flutter doctor --android-licenses
```
Accept all licenses by typing `y` when prompted.

### Step 3: Create Android Virtual Device (AVD)

1. In Android Studio, go to **Tools → Device Manager**
2. Click **"Create Device"**
3. Select a device (e.g., **Pixel 5** or **Pixel 6**)
4. Click **Next**
5. Download a system image (e.g., **Android 13 (Tiramisu)** or **Android 14**)
6. Click **Next** and then **Finish**

### Step 4: Verify Android Setup

```bash
flutter doctor
```

You should see:
```
[✓] Android toolchain - develop for Android devices
```

### Step 5: Run on Android

```bash
# List available devices
flutter devices

# Run the app
flutter run
```

Or run on a specific device:
```bash
flutter run -d <device-id>
```

---

## iOS Setup (macOS only)

### Step 1: Install Xcode

1. **Open App Store** (should have opened automatically)
2. **Search for "Xcode"**
3. **Click "Get" or "Install"** (large download, ~15GB, may take 30-60 minutes)
4. **Wait for installation to complete**

### Step 2: Configure Xcode

After Xcode is installed, open Terminal and run:

```bash
# Switch to Xcode command line tools
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer

# Run first launch setup
sudo xcodebuild -runFirstLaunch
```

**Note**: You'll need to enter your password for `sudo` commands.

### Step 3: Accept Xcode License

```bash
sudo xcodebuild -license accept
```

### Step 4: Install CocoaPods

```bash
sudo gem install cocoapods
```

### Step 5: Install iOS Dependencies

```bash
cd ios
pod install
cd ..
```

### Step 6: Open iOS Simulator

```bash
open -a Simulator
```

### Step 7: Verify iOS Setup

```bash
flutter doctor
```

You should see:
```
[✓] Xcode - develop for iOS and macOS
```

### Step 8: Run on iOS

```bash
flutter run -d ios
```

---

## Troubleshooting

### Android Issues

**Problem**: `Unable to locate Android SDK`
- **Solution**: Open Android Studio → Preferences → Appearance & Behavior → System Settings → Android SDK
- Note the SDK location and run: `flutter config --android-sdk <path>`

**Problem**: No devices found
- **Solution**: 
  1. Make sure an emulator is running: `flutter emulators --launch <emulator-id>`
  2. Or connect a physical device via USB with USB debugging enabled

**Problem**: License acceptance failed
- **Solution**: Run `flutter doctor --android-licenses` and accept all licenses

### iOS Issues

**Problem**: CocoaPods not working
- **Solution**: 
  ```bash
  sudo gem uninstall cocoapods
  sudo gem install cocoapods
  ```

**Problem**: Pod install fails
- **Solution**: 
  ```bash
  cd ios
  rm -rf Pods Podfile.lock
  pod install
  cd ..
  ```

**Problem**: Xcode command line tools not found
- **Solution**: 
  ```bash
  sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
  ```

---

## Testing on Physical Devices

### Android Physical Device

1. **Enable Developer Options** on your Android device:
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times
   
2. **Enable USB Debugging**:
   - Go to Settings → Developer Options
   - Enable "USB Debugging"

3. **Connect device via USB** and run:
   ```bash
   flutter devices
   flutter run
   ```

### iOS Physical Device

1. **Connect your iPhone/iPad via USB**
2. **Trust the computer** on your device
3. **Open Xcode** → Window → Devices and Simulators
4. **Select your device** and trust it
5. **Run**:
   ```bash
   flutter run -d ios
   ```

---

## Next Steps

Once setup is complete:

1. **Verify everything works**:
   ```bash
   flutter doctor -v
   ```

2. **Run the app**:
   ```bash
   flutter run
   ```

3. **Build for production**:
   ```bash
   # Android
   flutter build apk --release
   
   # iOS
   flutter build ios --release
   ```

---

## Need Help?

- Check `flutter doctor -v` for detailed diagnostics
- Visit [Flutter Documentation](https://flutter.dev/docs)
- Check [Flutter Troubleshooting](https://flutter.dev/docs/get-started/install/macos#troubleshooting)

