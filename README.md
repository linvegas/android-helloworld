# Android Hello World

Building an Android APK without those annoying build systems

## Dependencies

- [Java SDK](https://openjdk.org)
- [Android SDK](https://developer.android.com/studio)
    - platform-tools for `adb`
    - build-tools for `d8` `aapt` `zipalign` and `apksigner`
- `zip` command

## Building and Running

Before running, check if `$ANDROID_HOME` correspond to your system `android-sdk` directory.
Every Android SDK tools should be inside one directory.
Also check if the build tools versions are the same as the ones installed in your system.
If not, simply change the global variables versions in `build.sh`.

Just build:

```console
./build.sh
```

Build and install the APK in the Android device:

```console
./build.sh install
```
