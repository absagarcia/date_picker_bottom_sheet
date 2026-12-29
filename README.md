# DatePickerBottomSheet

`DatePickerBottomSheet` is a customizable widget that combines a `TextFormField` with a calendar in a bottom sheet, providing a user-friendly date input experience.

| Standard                                                                              | Liquid Glass (iOS 26+)                                                                 | Liquid Glass (imitation)                                                                                   |
| ------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| <img src="assets/standard.png" alt="Standard calendar in a bottom sheet" width="240"> | <img src="assets/glass.png" alt="Calendar on Apple's native Liquid Glass" width="240"> | <img src="assets/glass-imitation.png" alt="Calendar on the Flutter imitation of Liquid Glass" width="240"> |

## Features

- Combines a text field with a calendar in a bottom sheet.
- Optional Liquid Glass calendar, powered by [molten_glass](https://pub.dev/packages/molten_glass).
- Customizable text field appearance.
- Supports external controllers and validation.
- Option to select only future dates.
- Customizable title and confirm button text.
- Flexible date format support.

## Installation

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  date_picker_bottom_sheet: ^1.1.2
```

Requires Flutter 3.47 and Dart 3.13 or later.

## Usage

```dart
import 'package:date_picker_bottom_sheet/date_picker_bottom_sheet.dart';

DatePickerBottomSheet(
  controller: myController,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please select a date';
    }
    return null;
  },
  onChanged: (value) => print('Selected date: $value'),
)
```

### Liquid Glass

Set `useGlass` to draw the calendar and its button on glass:

```dart
DatePickerBottomSheet(
  useGlass: true,
  glassStyle: GlassStyle.regular, // or GlassStyle.clear
  glassTint: Colors.indigo, // defaults to the theme's primary color
)
```

iOS 26 and later use Apple's own glass. Every other platform gets a Flutter imitation. The effect shows best over a colorful background.

**Building for iOS:** `molten_glass` 0.0.1 doesn't resolve with Swift Package Manager, and the build fails with `product 'molten-glass' ... not found`. This affects every iOS app that uses this package, even with `useGlass` off. Until it is fixed upstream, use CocoaPods by adding this to your app's `pubspec.yaml`:

```yaml
flutter:
  config:
    enable-swift-package-manager: false
```

## Properties

| Property                 | Description                                                                                       | Default                      |
| ------------------------ | ------------------------------------------------------------------------------------------------- | ---------------------------- |
| `controller`             | Controller for the text field.                                                                    | An internal controller       |
| `validator`              | Validates the text field.                                                                         | None                         |
| `onChanged`              | Called with the formatted date when it is confirmed.                                              | None                         |
| `decoration`             | Decoration of the text field. Overrides `labelText`, `hintText` and `suffixIcon`.                 | None                         |
| `labelText`              | Label of the text field.                                                                          | `'Select a date'`            |
| `hintText`               | Hint of the text field.                                                                           | The date format in uppercase |
| `suffixIcon`             | Widget at the end of the text field.                                                              | A calendar icon              |
| `style`                  | Text style of the text field.                                                                     | None                         |
| `dateFormat`             | Format used to display and parse dates.                                                           | `'dd-MM-yyyy'`               |
| `firstDate`              | Earliest selectable date.                                                                         | Today                        |
| `lastDate`               | Latest selectable date.                                                                           | Five years from today        |
| `selectableFutureOnly`   | Disables days before today. To pick past dates, set it to `false` and set an earlier `firstDate`. | `true`                       |
| `selectableDayPredicate` | Decides which days are selectable. Replaces `selectableFutureOnly`.                               | None                         |
| `bottomSheetText`        | Title of the bottom sheet.                                                                        | `'Select a date'`            |
| `confirmButtonText`      | Text of the confirm button.                                                                       | `'Accept'`                   |
| `cancelButtonText`       | Not shown at the moment: the sheet closes with an icon.                                           | `'Cancel'`                   |
| `useGlass`               | Draws the calendar and its button on Liquid Glass.                                                | `false`                      |
| `glassStyle`             | `GlassStyle.regular` (blurred) or `GlassStyle.clear` (see-through).                               | `GlassStyle.regular`         |
| `glassTint`              | Color of the confirm button's glass.                                                              | The theme's primary color    |

## Contributing

We welcome contributions! All changes to `main` must go through a pull request with passing CI checks and maintainer approval.

To contribute to this project:

1. Fork the repository and create a new branch.
2. Enable the pre-push Git hook so formatting, analysis and tests run automatically before every `git push`:

   ```sh
   ./tool/setup_hooks.sh
   ```

3. Make your changes and run the full check suite at any time:

   ```sh
   ./tool/check.sh
   ```

4. Push your branch and open a pull request targeting `main`.

## Support me

If you find this project helpful, consider buying me a coffee!

<a href="https://buymeacoffee.com/absalongarcia" target="_blank">
    <img src="https://cdn.buymeacoffee.com/buttons/default-orange.png" alt="Buy Me A Coffee" height="41" width="174">
</a>

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Acknowledgements

- Flutter and Dart
- [intl](https://pub.dev/packages/intl) for date formatting
- [material_ui](https://pub.dev/packages/material_ui) for the Material widgets
- [molten_glass](https://pub.dev/packages/molten_glass) for Liquid Glass
