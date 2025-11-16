#!/bin/bash

# Script to remove tracked files that should be ignored
# This will remove them from git tracking but keep them locally

echo "🧹 Cleaning up git repository..."

# Remove build directories
echo "Removing build directories..."
git rm -r --cached build/ 2>/dev/null || true
git rm -r --cached .dart_tool/ 2>/dev/null || true

# Remove Android build files
echo "Removing Android build files..."
git rm -r --cached android/.gradle/ 2>/dev/null || true
git rm --cached android/local.properties 2>/dev/null || true
git rm -r --cached android/app/build/ 2>/dev/null || true
git rm -r --cached android/.idea/ 2>/dev/null || true

# Remove iOS build files
echo "Removing iOS build files..."
git rm -r --cached ios/Pods/ 2>/dev/null || true
git rm -r --cached ios/.symlinks/ 2>/dev/null || true
git rm -r --cached ios/Flutter/App.framework 2>/dev/null || true
git rm -r --cached ios/Flutter/Flutter.framework 2>/dev/null || true
git rm -r --cached ios/Flutter/Flutter.podspec 2>/dev/null || true
git rm -r --cached ios/Flutter/ephemeral/ 2>/dev/null || true
git rm -r --cached ios/Flutter/flutter_assets/ 2>/dev/null || true
git rm -r --cached ios/Flutter/Generated.xcconfig 2>/dev/null || true
git rm -r --cached ios/Flutter/.last_build_id 2>/dev/null || true
git rm -r --cached ios/DerivedData/ 2>/dev/null || true
git rm -r --cached ios/.generated/ 2>/dev/null || true

# Remove IDE files
echo "Removing IDE files..."
git rm -r --cached .idea/ 2>/dev/null || true
git rm -r --cached .vscode/ 2>/dev/null || true
find . -name "*.iml" -exec git rm --cached {} \; 2>/dev/null || true

# Remove system files
echo "Removing system files..."
find . -name ".DS_Store" -exec git rm --cached {} \; 2>/dev/null || true

# Remove pub cache and packages
echo "Removing pub files..."
git rm --cached .packages 2>/dev/null || true
git rm --cached pubspec.lock 2>/dev/null || true

# Remove macOS build files
echo "Removing macOS build files..."
git rm -r --cached macos/Flutter/ephemeral/ 2>/dev/null || true
git rm -r --cached macos/Flutter/GeneratedPluginRegistrant.swift 2>/dev/null || true

echo "✅ Cleanup complete!"
echo ""
echo "📝 Next steps:"
echo "1. Review the changes: git status"
echo "2. Commit the cleanup: git commit -m 'chore: remove build files and generated artifacts from git'"
echo "3. The .gitignore will now prevent these files from being tracked again"

