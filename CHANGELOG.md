# Changelog

All notable changes to this project will be documented in this file.

## [1.1.0]

### Added

- Shared top-level `grades` JSON configuration with customizable cutoff rules,
  summer window settings, and grade labels.
- Automatic child grade derivation from DOB plus grade config, including
  `Summer -> <next grade>` display during the configured summer period.
- Safer child DOB parsing that avoids crashes on invalid or missing date values.
- Daily dashboard auto-refresh at midnight and on app resume so age, next-event,
  and grade displays stay current without restarting the app.
- Expanded tests covering grade-config fallback, summer behavior, and invalid
  child DOB handling.

### Changed

- Removed per-child `grade` overrides so child grade display now comes only
  from DOB and the shared `grades` config.
- Split the dashboard into separate `Events`, `Adults`, and `Children`
  sections, with events shown first.
- Updated sample data and README examples to use U.S.-style sample grade labels.
- Updated child badge accent logic to use computed school-age buckets instead of
  hard-coded label text, so custom label sets keep their intended colors.
- Reordered sample and private JSON files to follow the dashboard display order:
  `events`, `adults`, `children`, then `grades`.
- Refreshed docs to describe the new grade-config structure and private-data
  workflow.

## [1.0.0] - 2026-03-15

Initial fully working release.

### Added

- Android-first Flutter family dashboard with local JSON-driven family data.
- Sample and private data workflow using `assets/data/family.sample.json` and local `assets/data/family.private.json`.
- Android launcher icon generation from `assets/icon/app_icon.png`.
- Tests for date logic and family data loading.
- Project documentation for setup, workflow, pre-commit hooks, and private local builds.

### Changed

- Finalized the release build and local private-data workflow using `--dart-define=FAMILY_JSON=assets/data/family.private.json`.
- Optimized the app icon source to satisfy repository file-size checks.

### Notes

- `assets/data/family.private.json` is intentionally ignored by Git and stays local to each machine.
- APKs built on a machine that has `assets/data/family.private.json` may include private data and should be treated as private artifacts.
