library date_picker_textfield;

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:molten_glass/molten_glass.dart';

export 'package:molten_glass/molten_glass.dart' show GlassStyle;

/// A customizable widget for selecting dates through a bottom sheet.
///
/// Combines a `TextFormField` with a calendar date picker for user-friendly
/// date input. Supports external controllers, validation, and various
/// customizations for appearance and functionality.
///
/// Example usage:
/// ```dart
/// DatePickerBottomSheet(
///   controller: myController,
///   validator: (value) => value?.isEmpty == true ? 'Select a date' : null,
///   onChanged: (value) => print('Date selected: $value'),
/// )
/// ```
class DatePickerBottomSheet extends StatefulWidget {
  /// Controller for managing the text field content.
  ///
  /// If not provided, an internal controller will be used.
  final TextEditingController? controller;

  /// Validator function for the text field.
  ///
  /// Can be used to ensure that the selected date meets specific requirements.
  final FormFieldValidator<String>? validator;

  /// Callback triggered when the date changes.
  ///
  /// Provides the formatted date string as its parameter.
  final ValueChanged<String>? onChanged;

  /// Decoration for the `TextFormField`.
  ///
  /// Overrides [labelText], [hintText], and [suffixIcon] if provided.
  final InputDecoration? decoration;

  /// Label text displayed within the `TextFormField`.
  ///
  /// Ignored if [decoration] is provided.
  final String? labelText;

  /// Hint text displayed within the `TextFormField`.
  ///
  /// Defaults to the provided date format.
  final String? hintText;

  /// Format for displaying and parsing dates.
  ///
  /// Defaults to `'dd-MM-yyyy'`.
  final String dateFormat;

  /// The earliest selectable date.
  ///
  /// Defaults to the current date if not provided.
  final DateTime? firstDate;

  /// The latest selectable date.
  ///
  /// Defaults to five years from the current date if not provided.
  final DateTime? lastDate;

  /// Icon displayed at the end of the `TextFormField`.
  ///
  /// Defaults to a calendar icon with a tap handler to open the bottom sheet.
  final Widget? suffixIcon;

  /// Text style for the `TextFormField`.
  ///
  /// Applies to the displayed date and placeholder text.
  final TextStyle? style;

  /// Whether only future dates can be selected.
  ///
  /// Defaults to `true`.
  final bool selectableFutureOnly;

  /// Text for the confirmation button in the bottom sheet.
  ///
  /// Defaults to `'Accept'`.
  final String confirmButtonText;

  /// Text for the cancel button in the bottom sheet.
  ///
  /// Defaults to `'Cancel'`.
  final String cancelButtonText;

  /// Text displayed at the top of the bottom sheet.
  ///
  /// Provides context to the user about the current selection task.
  final String? bottomSheetText;

  /// Predicate to determine which days are selectable.
  ///
  /// Defaults to allowing all future days if [selectableFutureOnly] is `true`.
  final bool Function(DateTime date)? selectableDayPredicate;

  /// Whether the calendar and its button are drawn on Liquid Glass.
  ///
  /// Uses Apple's own glass on iOS 26 and later, and a Flutter imitation
  /// everywhere else. Defaults to `false`.
  final bool useGlass;

  /// The glass variant, either regular (blurred) or clear (see-through).
  ///
  /// Ignored unless [useGlass] is `true`.
  final GlassStyle glassStyle;

  /// Color of the confirmation button's glass.
  ///
  /// The color's opacity sets how strongly it tints. Defaults to the theme's
  /// primary color. Ignored unless [useGlass] is `true`.
  final Color? glassTint;

  /// Creates a `DatePickerBottomSheet` with customizable properties.
  const DatePickerBottomSheet({
    super.key,
    this.controller,
    this.validator,
    this.onChanged,
    this.decoration,
    this.labelText,
    this.hintText,
    this.dateFormat = 'dd-MM-yyyy',
    this.firstDate,
    this.lastDate,
    this.suffixIcon,
    this.style,
    this.selectableFutureOnly = true,
    this.confirmButtonText = 'Accept',
    this.cancelButtonText = 'Cancel',
    this.selectableDayPredicate,
    this.bottomSheetText = 'Select a date',
    this.useGlass = false,
    this.glassStyle = GlassStyle.regular,
    this.glassTint,
  });

  @override
  State<DatePickerBottomSheet> createState() => _DatePickerBottomSheetState();
}

/// Internal state for `DatePickerBottomSheet`.
///
/// Manages the lifecycle of the text controller and handles date selection.
class _DatePickerBottomSheetState extends State<DatePickerBottomSheet> {
  late TextEditingController _internalController;

  @override
  void initState() {
    super.initState();
    _internalController = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _internalController.dispose();
    }
    super.dispose();
  }

  /// Opens the bottom sheet to select a date.
  Future<void> _selectDate(BuildContext context) async {
    DateTime now = DateTime.now();
    DateTime initialDate = now;

    if (_internalController.text.isNotEmpty) {
      try {
        initialDate = DateFormat(widget.dateFormat)
            .parse(_internalController.text);
      } catch (e) {
        // Invalid date format, fallback to current date
      }
    }

    DateTime selectedDate = initialDate;

    final calendar = CalendarDatePicker(
      initialDate: initialDate,
      firstDate: widget.firstDate ?? now,
      lastDate: widget.lastDate ?? now.add(const Duration(days: 1825)),
      onDateChanged: (date) => selectedDate = date,
      selectableDayPredicate:
          widget.selectableDayPredicate ??
          (date) => widget.selectableFutureOnly
              ? date.isAfter(now.subtract(const Duration(days: 1)))
              : true,
    );

    void confirm(BuildContext sheetContext) {
      final formattedDate = DateFormat(widget.dateFormat).format(selectedDate);
      setState(() => _internalController.text = formattedDate);
      widget.onChanged?.call(formattedDate);
      Navigator.pop(sheetContext);
    }

    if (widget.useGlass) {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        // A light barrier keeps the content behind the glass visible.
        barrierColor: Colors.black12,
        builder: (sheetContext) => _buildGlassSheet(
          sheetContext,
          calendar,
          () => confirm(sheetContext),
        ),
      );
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildHeader(sheetContext),
              Expanded(child: calendar),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => confirm(sheetContext),
                  child: Text(widget.confirmButtonText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the title row with its close button.
  Widget _buildHeader(BuildContext sheetContext) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            widget.bottomSheetText ?? '',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        IconButton(
          onPressed: () => Navigator.pop(sheetContext),
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }

  /// Builds the Liquid Glass version of the sheet.
  ///
  /// The button sits below the calendar's glass, not on it: interactive glass
  /// owns its touches. One group hosts both in a single platform view.
  Widget _buildGlassSheet(
    BuildContext sheetContext,
    Widget calendar,
    VoidCallback onConfirm,
  ) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: GlassGroup.custom(
          spacing: 0,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GlassSurface(
                style: widget.glassStyle,
                shape: const GlassShape.roundedRectangle(cornerRadius: 32),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Material(
                  type: MaterialType.transparency,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [_buildHeader(sheetContext), calendar],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              GlassButton(
                style: widget.glassStyle,
                tint:
                    widget.glassTint ??
                    Theme.of(sheetContext).colorScheme.primary,
                minimumSize: 52,
                onPressed: onConfirm,
                child: Text(widget.confirmButtonText),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final decoration =
        widget.decoration ??
        InputDecoration(
          labelText: widget.labelText ?? 'Select a date',
          hintText: widget.hintText ?? widget.dateFormat.toUpperCase(),
          suffixIcon:
              widget.suffixIcon ??
              IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () => _selectDate(context),
              ),
        );

    return TextFormField(
      controller: _internalController,
      decoration: decoration,
      readOnly: true,
      onTap: () => _selectDate(context),
      style: widget.style,
      validator: widget.validator,
      onChanged: widget.onChanged,
    );
  }
}
