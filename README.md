<!-- README.md -->
<!-- Run, build, and local data notes for the Family Dashboard Flutter app. -->
<!-- Documents JSON usage, local overrides, and Android-first workflow. -->

# Family Dashboard

Dark, Android-first Flutter dashboard for family status tracking with local JSON assets and compact developer-dashboard styling.

## Docs

Project guides live in `docs/`:

- `docs/00-code-pre-commit.md`
- `docs/01-code-workflow-with-header-files.md`
- `docs/02-install-prerequisites.md`
- `docs/03-build-with-own-info.md`

## Run

Install Flutter, then fetch packages and run the app:

```bash
flutter pub get
flutter run
```

By default the app loads:

```text
assets/data/family.sample.json
```

## Build

Build a release APK with the bundled sample data:

```bash
flutter build apk --release
```

## Private Local JSON

Create a local file at:

```text
assets/data/family.private.json
```

That file is ignored by Git. To run or build with your local private data, use
the asset-path dart define:

```bash
flutter run --dart-define=FAMILY_JSON=assets/data/family.private.json
```

Release build example:

```bash
flutter build apk --release --dart-define=FAMILY_JSON=assets/data/family.private.json
```

If you do not pass a dart define, the app loads the committed sample file:

```text
assets/data/family.sample.json
```

Because the whole `assets/data/` folder is bundled for local convenience, any
APK you build on your machine may include `family.private.json` if that file is
present locally. That is fine for a personal build, but you should treat those
APKs as private.

## JSON Format

Use this structure for both sample and private files. `grade` is optional for
children and overrides the automatic grade calculation when present:

```json
{
  "adults": [
    {
      "name": "Adult 1",
      "role": "Husband",
      "dob": "1988-03-14"
    },
    {
      "name": "Adult 2",
      "role": "Wife",
      "dob": "1991-11-08"
    }
  ],
  "events": [
    {
      "name": "Together",
      "type": "anniversary",
      "date": "2015-07-21",
      "status": "Anniv"
    },
    {
      "name": "Marriage",
      "type": "anniversary",
      "date": "2020-09-12",
      "status": "Anniv"
    }
  ],
  "children": [
    {
      "name": "Child 1",
      "dob": "2013-02-18",
      "grade": "Gr 6"
    },
    {
      "name": "Child 2",
      "dob": "2017-10-03",
      "grade": "Gr 2"
    }
  ]
}
```
