#!/bin/bash
# Build script for AndroidGame APK
# Prerequisites: Node.js 22+, JDK 17+, Android SDK with platform-tools, build-tools, and platform

echo "=== AndroidGame APK Build Script ==="

# Check for required commands
check_command() {
    command -v "$1" >/dev/null 2>&1 || { echo >&2 "Error: $1 is required but not installed. Aborting."; exit 1; }
}

check_command node
check_command java
check_command git

# Check for ANDROID_HOME or sdk.dir in local.properties
if [ -z "$ANDROID_HOME" ]; then
    if [ -f "android/local.properties" ]; then
        export ANDROID_HOME=$(grep 'sdk.dir' android/local.properties | cut -d'=' -f2)
        echo "ANDROID_HOME set from local.properties: $ANDROID_HOME"
    else
        echo >&2 "Error: ANDROID_HOME environment variable not set and android/local.properties not found."
        echo >&2 "Please set ANDROID_HOME to your Android SDK directory."
        exit 1
    fi
fi

# Check for java version
java_version=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}')
echo "Java version: $java_version"

# Check for node version
node_version=$(node --version)
echo "Node.js version: $node_version"

# Sync web assets with capacitor
echo "Syncing web assets..."
npx cap copy

# Build the APK using capacitor (which uses gradle)
echo "Building APK with Capacitor..."
npx cap build android

# If capacitor build fails, try gradle directly
if [ $? -ne 0 ]; then
    echo "Capacitor build failed, trying Gradle directly..."
    cd android
    chmod +x gradlew
    ./gradlew assembleDebug
    if [ $? -eq 0 ]; then
        echo "APK built successfully via Gradle!"
        echo "APK location: android/app/build/outputs/apk/debug/app-debug.apk"
    else
        echo "Gradle build also failed."
        exit 1
    fi
else
    echo "APK built successfully via Capacitor!"
    echo "APK location: android/app/build/outputs/apk/debug/app-debug.apk"
fi

echo "=== Build completed ==="
