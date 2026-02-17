#!/usr/bin/env bash

set -xe

ANDROID_HOME="/opt/android-sdk"
PLATFORM_VERSION="android-36"
BUILD_TOOLS_VERSION="36.1.0"
APK_NAME="HelloWorld.apk"

if [[ "$1" == "clean" ]]; then
    rm -r bin/ dex/ build/
    exit 0
fi

javac \
    -d bin \
    -classpath "${ANDROID_HOME}/platforms/${PLATFORM_VERSION}/android.jar" \
    src/com/example/helloworld/*.java

mkdir -p dex
$ANDROID_HOME/build-tools/$BUILD_TOOLS_VERSION/d8 \
    --lib "${ANDROID_HOME}/platforms/${PLATFORM_VERSION}/android.jar" \
    --output dex bin/com/example/helloworld/MainActivity.class

mkdir -p build/compiled
$ANDROID_HOME/build-tools/$BUILD_TOOLS_VERSION/aapt package \
    -f -M AndroidManifest.xml \
    -I "${ANDROID_HOME}/platforms/${PLATFORM_VERSION}/android.jar" \
    -F build/compiled/resources.apk

zip -j build/compiled/resources.apk dex/classes.dex

$ANDROID_HOME/build-tools/$BUILD_TOOLS_VERSION/zipalign \
    -f 4 \
    build/compiled/resources.apk \
    build/$APK_NAME

if [[ ! -f build/debug.keystore ]]; then
    keytool \
        -genkey -v -keystore build/debug.keystore -alias androiddebugkey \
        -dname "CN=Placeholder, OU=Placeholder, O=Placeholder, L=Placeholder, ST=Placeholder, C=Placeholder" \
        -keyalg RSA -keysize 2048 -validity 10000 -storepass android -keypass android
fi

$ANDROID_HOME/build-tools/$BUILD_TOOLS_VERSION/apksigner sign \
    --ks build/debug.keystore \
    --ks-pass pass:android \
    --min-sdk-version 36 \
    build/$APK_NAME

# This will only work if your Android device is already connected and recognized on the system
# Run `adb devices` to check this
if [[ "$1" == "install" ]]; then
    adb uninstall com.example.helloworld || true
    adb install -r build/$APK_NAME
    adb shell am start -n com.example.helloworld/.MainActivity
fi
