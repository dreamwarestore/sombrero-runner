# Android Game - Sombrero Runner

A simple platformer game built with Phaser 3 and Capacitor, ready to be built into an Android APK.

## Project Structure

- `www/` - Contains the web assets (HTML, CSS, JavaScript)
- `android/` - Capacitor-generated Android project
- `capacitor.config.json` - Capacitor configuration

## Prerequisites

To build the APK, you need to install the following:

1. **Node.js** (version 22 or higher) - already used in development
2. **Java Development Kit (JDK)** - version 17 or higher
3. **Android SDK** - with the following components:
   - Android SDK Platform-Tools
   - Android SDK Build-Tools (version 33.0.0 or higher)
   - Android SDK Platform (API level 34 or higher)
   - Android Emulator (optional, for testing)

## Setup

1. Install Node.js (if not already installed):
   ```bash
   # Using nvm
   nvm install 22
   nvm use 22
   ```

2. Install JDK 17:
   ```bash
   # On Ubuntu/Debian
   sudo apt-get install openjdk-17-jdk
   # Or download from https://adoptium.net/
   ```

3. Install Android SDK Command Line Tools:
   - Download from https://developer.android.com/studio#command-tools
   - Extract to a directory of your choice (e.g., `$HOME/Android/Sdk`)
   - Make sure the `cmdline-tools/latest/bin` directory is in your PATH

4. Install the necessary SDK packages:
   ```bash
   sdkmanager "platform-tools" "build-tools;33.0.0" "platform;android-34"
   sdkmanager --licenses
   ```

## Building the APK

1. Clone or copy this project to your machine.

2. Install Node.js dependencies:
   ```bash
   npm install
   ```

3. Ensure the web assets are synced to the Android project:
   ```bash
   npx cap copy
   ```

4. Set the Android SDK location in the `android/local.properties` file:
   ```
   sdk.dir=/path/to/your/android/sdk
   ```
   (This file may already exist; if not, create it.)

5. Build the debug APK:
   ```bash
   npx cap build android
   ```
   Or directly with Gradle:
   ```bash
   cd android
   ./gradlew assembleDebug
   ```

6. The generated APK will be located at:
   ```
   android/app/build/outputs/apk/debug/app-debug.apk
   ```

## Game Description

Sombrero Runner is a simple platformer where the player controls a character that runs and jumps to collect stars while avoiding bombs. The game features:

- Simple controls: left/right arrows to move, up arrow to jump
- Collect stars to increase score
- Avoid bombs (touching a bomb ends the game)
- Retro-style graphics

## Customization

You can modify the game by editing the files in the `www/` directory:
- `index.html` - The main HTML file
- `game.js` - The game logic (using Phaser 3)
- Add your own assets (images, sounds) and update the game.js accordingly

## License

This project is open source and available for modification and distribution.

