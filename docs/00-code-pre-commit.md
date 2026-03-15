<!-- 00-code-pre-commit.md -->
<!-- Pre-commit setup and day-to-day usage for repository hygiene and Flutter checks. -->
<!-- Covers install, hook behavior, and common commands for this repo. -->

# 00 - Code Pre-Commit

This repository includes a shared pre-commit configuration in
[`../.pre-commit-config.yaml`](../.pre-commit-config.yaml).

## What It Runs

On `pre-commit`:

- metadata validation hooks
- file hygiene hooks like trailing whitespace and merge-conflict checks
- YAML validation
- GitGuardian secret scanning
- `dart format --output=none --set-exit-if-changed lib test`
- `flutter analyze`

On `pre-push`:

- GitGuardian push scan
- `flutter test`

## Install

You need `pre-commit` installed locally. A common setup is:

```bash
pipx install pre-commit
```

Then install the hooks for this repository:

```bash
pre-commit install
pre-commit install --hook-type pre-push
```

If you use the GitGuardian hooks, make sure `ggshield` is available and set up
for your machine.

## Useful Commands

Run everything against the current repository:

```bash
pre-commit run --all-files
```

Run only one hook:

```bash
pre-commit run flutter-analyze --all-files
pre-commit run dart-format --all-files
```

Reinstall hooks after config changes:

```bash
pre-commit install
pre-commit install --hook-type pre-push
```

## Notes

- The local hooks expect `flutter` and `dart` to be available on your `PATH`.
- The test hook runs on `pre-push` to keep normal commits lighter.
- If a formatting hook fails, fix the file and commit again.
