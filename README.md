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

Use this structure for both sample and private files. Child grades are derived
only from DOB plus the shared top-level `grades` config. During the configured
summer window, the app shows `Summer -> <next grade>` so the next school level
is visible before the new school year starts.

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
  "grades": {
    "cutoff_month": 9,
    "cutoff_day": 30,
    "summer": {
      "start_month": 7,
      "start_day": 1,
      "end_month": 8,
      "end_day": 31,
      "label": "Summer"
    },
    "levels": [
      { "age": 4, "label": "Pre-K" },
      { "age": 5, "label": "Kindergarten" },
      { "age": 6, "label": "Grade 1" },
      { "age": 7, "label": "Grade 2" },
      { "age": 8, "label": "Grade 3" },
      { "age": 9, "label": "Grade 4" },
      { "age": 10, "label": "Grade 5" },
      { "age": 11, "label": "Grade 6" },
      { "age": 12, "label": "Grade 7" },
      { "age": 13, "label": "Grade 8" },
      { "age": 14, "label": "Grade 9" },
      { "age": 15, "label": "Grade 10" },
      { "age": 16, "label": "Grade 11" }
    ]
  },
  "children": [
    {
      "name": "Child 1",
      "dob": "2013-02-18"
    },
    {
      "name": "Child 2",
      "dob": "2017-10-03"
    }
  ]
}
```

If `grades` is missing or malformed, the app falls back to the built-in
defaults shown above.
