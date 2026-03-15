# Changelog

All notable changes to this project will be documented in this file.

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
