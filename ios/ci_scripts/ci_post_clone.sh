#!/bin/sh

# 1. Navigate to the project root (Xcode Cloud starts in the ios/ folder)
cd ../..

# 2. Install Homebrew dependencies (Node.js and CocoaPods)
# Note: Xcode Cloud environments usually have these, but this ensures versions match.
brew install node cocoapods

# 3. Install your project dependencies
npm install # Or use 'yarn install' if you use yarn

# 4. Generate the native iOS directory
# This creates the /ios folder that Xcode Cloud expects to see.
npx expo prebuild --platform ios

# 5. Install CocoaPods for the newly generated native project
cd ios
pod install

echo "Expo prebuild complete. Xcode Cloud will now begin the native build."
