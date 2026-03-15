<!-- 01-code-workflow-with-header-files.md -->
<!-- File header workflow for repo-owned source and config files that support comments. -->
<!-- Explains the naming, purpose, and exceptions for the header convention. -->

# 01 - Code Workflow With Header Files

This project uses a simple top-of-file header pattern for files that support
comments.

## Goal

The header should quickly answer:

- what file this is
- what the file is responsible for
- why it exists in the repo

## Pattern

Use a short three-line header when the file format supports comments.

Example for Dart:

```dart
// child.dart
// Child model for dashboard entries with safe parsing for optional DOB values.
```

Example for YAML or `.gitignore`:

```yaml
# pubspec.yaml
# Flutter package manifest for the Family Dashboard app and bundled assets.
# Defines package metadata, dependencies, and local asset directories.
```

Example for XML:

```xml
<!-- AndroidManifest.xml -->
<!-- Android app manifest for the Family Dashboard Flutter application. -->
<!-- Declares the Android label, launch activity, and Flutter embedding config. -->
```

Example for Markdown:

```md
<!-- README.md -->
<!-- Run, build, and local data notes for the Family Dashboard Flutter app. -->
<!-- Documents JSON usage, local overrides, and Android-first workflow. -->
```

## When To Add Headers

Add or keep headers in:

- repo-owned Dart files
- YAML config files
- Markdown docs
- XML files we maintain directly
- `.gitignore` and similar comment-friendly config files

## When Not To Add Headers

Do not force headers into files that do not support comments, such as:

- JSON files
- binary files
- generated assets

For generated files, only add headers if we intentionally maintain that file in
the repo and the header will not break the tool that reads it.

## Suggested Workflow

1. Create the file.
2. Add the short header immediately.
3. Keep the wording practical and brief.
4. Update the header when the file’s role changes.

## Style Tips

- Keep the first line to the file name.
- Keep the next one or two lines focused on responsibility, not history.
- Avoid big banner blocks.
- Prefer plain language over internal jargon.
