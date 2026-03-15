<!-- 02-install-prerequisites.md -->
<!-- Local machine setup guide for building and testing the Flutter Android app. -->
<!-- Covers Flutter, Android SDK, Java, and optional pre-commit tooling. -->

# 02 - Install Prerequisites

To build this project from your own PC, you need the Android and Flutter
toolchain available locally.

## Best Ubuntu Setup

For this repo, the best Ubuntu setup is:

- use `apt` for Linux prerequisites
- use Android Studio for the Android SDK and emulator
- use the official Flutter SDK install or the Flutter snap
- use `flutter upgrade` for future Flutter updates

If you want the simplest Ubuntu path, use the Flutter snap. If you want more
control and a setup closer to Flutter’s main install docs, use the official SDK
bundle.

## Required Tools

- Git
- Flutter SDK on your `PATH`
- Android SDK
- Android build tools through Android Studio or command-line Android tools
- Java 17

## Recommended Extras

- Android Studio for the emulator and SDK manager
- `pre-commit`
- `pipx`
- GitGuardian / `ggshield` if you want the secret-scan hooks to run locally

## Ubuntu Commands

Install the Linux prerequisites Flutter lists for Ubuntu and other
Debian-based systems:

```bash
sudo apt-get update -y && sudo apt-get upgrade -y
sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa openjdk-17-jdk python3 python3-pip pipx adb
pipx ensurepath
```

Close and reopen your terminal after `pipx ensurepath` if needed.

## Install Flutter

### Recommended Easy Ubuntu Option: Snap

```bash
sudo snap install flutter --classic
```

Then verify:

```bash
flutter --version
dart --version
```

### Alternative: Official Flutter SDK Bundle

If you prefer not to use Snap, download the latest stable Linux SDK bundle from
Flutter’s install docs, extract it somewhere under your home directory, and add
it to your `PATH`.

Example:

```bash
mkdir -p "$HOME/development"
tar xf ~/Downloads/flutter_linux_*.tar.xz -C "$HOME/development"
echo 'export PATH="$HOME/development/flutter/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
flutter --version
dart --version
```

## Update Flutter Later

For normal updates, use:

```bash
flutter upgrade
```

You usually do not need to update Flutter with `git pull`.

## Install Android Studio

Ubuntu command:

```bash
sudo snap install android-studio --classic
```

Android Studio is not strictly required, but it is the easiest and most
recommended way to install and manage the Android SDK needed for this repo.

After Android Studio installs:

1. Open Android Studio.
2. Install the latest stable Android SDK.
3. In SDK Tools, install:
   `Android SDK Build-Tools`, `Android SDK Command-line Tools`,
   `Android Emulator`, `Android SDK Platform-Tools`, `CMake`, and
   `NDK (Side by side)` only if a future plugin or native dependency asks for it.
4. After that, run:

```bash
flutter doctor
flutter doctor --android-licenses
```

## Minimum Local Checklist

Before building, these should all be true:

- `flutter --version` works
- `dart --version` works
- `flutter doctor` shows the Android toolchain as installed
- Java 17 is available
- a phone or emulator is only needed if you want to run the app directly
- no phone is required to build an APK file

## Android SDK Notes

This repo builds Android APKs, so the Android SDK must be installed locally.

If `flutter build apk` fails with a message about the Android SDK, make sure one
of these is correctly configured on your machine:

- `ANDROID_HOME`
- `ANDROID_SDK_ROOT`

Then rerun:

```bash
flutter doctor
```

Accept the Android licenses:

```bash
flutter doctor --android-licenses
flutter doctor -v
```

If you already hit an Android license error from `sdkmanager`, you can also run:

```bash
sdkmanager --licenses
```

For this repo, the NDK is not required by default anymore, so a plain Flutter
build should not ask for `ndk;...` unless you later add a dependency that needs
it.

## If Build Still Fails On Your Machine

If `flutter doctor -v` says:

- `cmdline-tools component is missing`
- Android SDK licenses are not accepted
- an NDK package license is not accepted

then fix the Android SDK first in Android Studio:

1. Open `Android Studio`.
2. Go to `More Actions` -> `SDK Manager`
   or inside a project use `Settings` -> `Android SDK`.
3. In `SDK Tools`, install or enable:
   `Android SDK Command-line Tools (latest)`,
   `Android SDK Platform-Tools`,
   `Android SDK Build-Tools`.
4. Apply the changes.
5. Back in the terminal, run:

```bash
flutter doctor --android-licenses
flutter doctor -v
```

If Flutter or Gradle still asks for a specific NDK version on your machine,
install that exact version in `SDK Tools` or with `sdkmanager` once the
command-line tools are present.

## Build Without A Phone

You do not need a phone connected to create the APK.

This works without any device attached:

```bash
flutter build apk --release --dart-define=FAMILY_JSON=assets/data/family.private.json
```

The generated APK will be created here:

```text
build/app/outputs/flutter-apk/app-release.apk
```

If you want a local copy inside the repo in a Git-ignored folder:

```bash
mkdir -p dist/apk
cp build/app/outputs/flutter-apk/app-release.apk dist/apk/family-dashboard-private.apk
```

The `dist/` directory is ignored in this repo.

## Java Notes

The Android project generated for this repo targets Java 17 in Gradle, so your
local Java install should match that.

## First-Time Setup Flow

```bash
git clone <your-repo-url>
cd family-dashboard
flutter pub get
flutter doctor
flutter doctor --android-licenses
```

If you also want the Git hooks:

```bash
pipx install pre-commit
pipx install ggshield
pre-commit install
pre-commit install --hook-type pre-push
```

## After Setup

Use these as your normal quality checks:

```bash
flutter analyze
flutter test
```

## Recommended Full Ubuntu Setup Flow

If you want one copy-paste sequence for most Ubuntu machines:

```bash
sudo apt-get update -y && sudo apt-get upgrade -y
sudo apt-get install -y curl git unzip xz-utils zip libglu1-mesa openjdk-17-jdk python3 python3-pip pipx adb
pipx ensurepath
sudo snap install flutter --classic
sudo snap install android-studio --classic
flutter --version
dart --version
java -version
flutter doctor
```
