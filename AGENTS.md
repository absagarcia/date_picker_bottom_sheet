# AGENTS.md

Flutter package with one public widget, `DatePickerBottomSheet`: a read-only `TextFormField` that opens a calendar in a bottom sheet.

## Layout

- `lib/date_picker_bottom_sheet.dart`: the whole package.
- `test/`: widget tests for the package.
- `example/`: demo app (Android and iOS) with the standard and the glass calendar.
- `assets/`: screenshots used by `README.md`.

## Commands

Run from the repository root:

```sh
flutter pub get
./tool/setup_hooks.sh   # Enable the pre-push hook (.githooks/pre-push)
./tool/check.sh         # Format check, analyze and tests for package + example
dart format lib test example/lib example/test
flutter analyze
flutter test
(cd example && flutter test)
(cd example && flutter run)
```

Formatting, analysis and both test suites must pass before a change is done.

## Conventions

- Write all code, comments, docs and default UI strings in English.
- Import Material widgets from `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`.
- Document every public member with `///`, including its default.
- When a public property or default changes, update its doc comment, the README table and the tests.
- Changing a default is visible to users of the package. Record it in `CHANGELOG.md` when releasing.

## Liquid Glass

- `useGlass` is opt-in. The standard sheet must keep working without any glass widget.
- Keep the confirm `GlassButton` outside the calendar's `GlassSurface`. Interactive native glass takes every touch inside its outline.
- Keep the calendar's `GlassSurface` non-interactive, or its days stop receiving taps.
- Keep both in one `GlassGroup`, so iOS hosts a single platform view.
- Widget tests only exercise the Flutter imitation. Check glass changes on an iOS 26+ simulator too, including a tap on the confirm button.
- `molten_glass` 0.0.1 names its Swift package product incorrectly, so the example disables Swift Package Manager in `example/pubspec.yaml` and builds with CocoaPods. Remove that setting, and the README note, once a fixed version is out.

## Screenshots

`standard.png` and `glass.png` come from an iOS 26+ simulator, and `glass-imitation.png` from an older one. Retake them with `xcrun simctl io booted screenshot <file>` when the sheet's look changes.
