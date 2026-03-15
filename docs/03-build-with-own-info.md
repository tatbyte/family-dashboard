<!-- 03-build-with-own-info.md -->
<!-- Build guide for running and packaging the app with private local family data. -->
<!-- Covers private JSON, local APK output, and safe Git behavior. -->

# 03 - Build With Own Info

This project is designed to load local JSON assets, with a private file kept
out of Git.

## Private Data File

Create this file on your machine:

```text
assets/data/family.private.json
```

That file is already ignored by Git in [../.gitignore](../.gitignore).

## Start From The Sample

Copy the sample and edit it with your own values:

```bash
cp assets/data/family.sample.json assets/data/family.private.json
```

Children no longer store a `grade` field directly. Instead, keep grade settings
in the shared top-level `grades` block:

- `cutoff_month`
- `cutoff_day`
- `summer.start_month`
- `summer.start_day`
- `summer.end_month`
- `summer.end_day`
- `summer.label`
- `levels`

During the configured summer window, the app shows `Summer -> <next grade>` so
you can already see the next school level.

## Run With Private Data

```bash
flutter run --dart-define=FAMILY_JSON=assets/data/family.private.json
```

If you do not pass `FAMILY_JSON`, the app loads the committed sample file from
`assets/data/family.sample.json`.

## Build A Release APK With Private Data

```bash
flutter build apk --release --dart-define=FAMILY_JSON=assets/data/family.private.json
```

This command does not require a phone to be connected.

The default Flutter build output stays under `build/`, which is already
ignored.

The generated APK will be here:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Optional Local APK Folder

If you want to keep a copy of the APK somewhere simpler after a build, use:

```bash
mkdir -p dist/apk
flutter build apk --release --dart-define=FAMILY_JSON=assets/data/family.private.json
cp build/app/outputs/flutter-apk/app-release.apk dist/apk/family-dashboard-private.apk
```

The `dist/` directory is also ignored by Git, so APK files copied there will
not be committed by accident. If `assets/data/family.private.json` exists on
your machine, treat those local APKs as private because they may contain your
personal data.

## Suggested Private Build Workflow

1. Update `assets/data/family.private.json`.
2. Run `flutter analyze`.
3. Run `flutter test`.
4. Build with `--dart-define=FAMILY_JSON=assets/data/family.private.json`.
5. Optionally copy the APK into `dist/apk/` for local sharing.

## One Command Sequence

```bash
mkdir -p dist/apk
flutter analyze
flutter test
flutter build apk --release --dart-define=FAMILY_JSON=assets/data/family.private.json
cp build/app/outputs/flutter-apk/app-release.apk dist/apk/family-dashboard-private.apk
```

## If The Build Fails Before Creating The APK

Check your Android toolchain first:

```bash
flutter doctor -v
flutter doctor --android-licenses
```

If `flutter doctor -v` says `cmdline-tools component is missing`, open Android
Studio and install `Android SDK Command-line Tools (latest)` from `SDK Tools`
before retrying the build.
