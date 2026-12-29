## 1.0.0

- Initial release.
- Added DatePickerTextField widget.

## 1.0.1

- Update documentation

## 1.1.0

- Added an optional Liquid Glass calendar, powered by `molten_glass`: `useGlass`, `glassStyle` and `glassTint`.
- Changed the default texts from Spanish to English: `confirmButtonText` is now `'Accept'`, `cancelButtonText` is `'Cancel'` and `bottomSheetText` is `'Select a date'`. Set them explicitly to keep the Spanish texts.
- Now requires Flutter 3.47 and Dart 3.13 or later, and uses `material_ui` for the Material widgets.
- Known issue: iOS builds fail with Swift Package Manager because of `molten_glass` 0.0.1, even with `useGlass` off. Set `enable-swift-package-manager: false` under `flutter: config:` in your app's `pubspec.yaml` to build with CocoaPods.
- Corrected the package name in the README, and added screenshots and the full list of properties.

## 1.1.1

- Explicitly declared supported platforms (`android`, `ios`, `linux`, `macos`, `web`, `windows`) in `pubspec.yaml` so pub.dev lists all platforms supported by the package instead of only iOS.
- Wrapped the standard bottom sheet in `SafeArea(top: false)` so the confirm button stays above the system navigation bar on edge-to-edge Android devices.
- Added Android support to the example app and Android-targeted widget tests.

## 1.1.2

- Formatted markdown tables in `README.md`.
- Updated the Buy Me a Coffee link and contributing instructions in `README.md`.
