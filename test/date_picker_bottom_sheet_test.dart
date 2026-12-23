import 'package:date_picker_bottom_sheet/date_picker_bottom_sheet.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:molten_glass/molten_glass.dart';

void main() {
  group('DatePickerBottomSheet() Tests', () {
    testWidgets('renders correctly with default properties', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: DatePickerBottomSheet())),
      );

      // Verify the widget renders correctly
      expect(find.byType(DatePickerBottomSheet), findsOneWidget);
      expect(find.text('Select a date'), findsOneWidget);
    });

    testWidgets('displays a date when selected', (tester) async {
      final controller = TextEditingController();
      final selectedDate = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
      );
      final formattedDate = DateFormat('dd-MM-yyyy').format(selectedDate);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DatePickerBottomSheet(
              controller: controller,
              dateFormat: 'dd-MM-yyyy',
              confirmButtonText: 'OK',
            ),
          ),
        ),
      );

      // Simulate a tap to open the date picker
      await tester.tap(find.byType(TextFormField));
      await tester.pumpAndSettle();

      // Simulate selecting a specific day (e.g., 15)
      await tester.tap(
        find.text(DateTime.now().day.toString()),
      ); // Select day 15 in the calendar
      await tester.tap(find.text('OK')); // Press the "OK" button
      await tester.pumpAndSettle();

      // Verify the controller contains the selected date in the expected format
      expect(controller.text, formattedDate);
    });

    testWidgets('validates input correctly with a validator', (tester) async {
      final key = GlobalKey<FormState>();
      String? validator(String? value) {
        if (value == null || value.isEmpty) {
          return 'Please select a date';
        }
        return null;
      }

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Form(
              key: key,
              child: DatePickerBottomSheet(
                validator: validator,
                confirmButtonText: 'OK',
              ),
            ),
          ),
        ),
      );

      // Simulate form validation
      final formState = key.currentState!;
      expect(
        formState.validate(),
        isFalse,
      ); // Should fail because no date is selected

      // Simulate selecting a date
      await tester.tap(find.byType(TextFormField));
      await tester.pumpAndSettle();
      await tester.tap(find.text('15')); // Select day 15
      await tester.tap(find.text('OK')); // Press "OK"
      await tester.pumpAndSettle();

      // Validate again after selecting a date
      expect(formState.validate(), isTrue);
    });

    testWidgets('onChanged callback is triggered when a date is selected', (
      tester,
    ) async {
      String? selectedDate;
      final expectedDate = DateTime(
        DateTime.now().year,
        DateTime.now().month,
        DateTime.now().day,
      );
      final formattedDate = DateFormat('dd-MM-yyyy').format(expectedDate);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DatePickerBottomSheet(
              onChanged: (value) {
                selectedDate = value;
              },
              confirmButtonText: 'OK',
            ),
          ),
        ),
      );

      // Simulate selecting a date
      await tester.tap(find.byType(TextFormField));
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(DateTime.now().day.toString()),
      ); // Select actual day
      await tester.tap(find.text('OK')); // Press "OK"
      await tester.pumpAndSettle();

      // Verify the onChanged callback was triggered with the selected date
      expect(selectedDate, formattedDate);
    });

    testWidgets('custom InputDecoration works as expected', (tester) async {
      const hintText = 'Custom hint';
      const labelText = 'Custom label';

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DatePickerBottomSheet(
              decoration: InputDecoration(
                hintText: hintText,
                labelText: labelText,
              ),
            ),
          ),
        ),
      );

      // Verify that the custom properties are displayed correctly
      expect(find.text(hintText), findsOneWidget);
      expect(find.text(labelText), findsOneWidget);
    });

    testWidgets('respects selectableFutureOnly = false', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DatePickerBottomSheet(selectableFutureOnly: false),
          ),
        ),
      );

      // Open the date picker
      await tester.tap(find.byType(TextFormField));
      await tester.pumpAndSettle();

      // Try selecting a past date (e.g., yesterday)
      final yesterday = DateTime.now().subtract(const Duration(days: 1));
      expect(
        find.text('${yesterday.day}'),
        findsOneWidget,
      ); // Should be selectable
    });

    testWidgets('does not use glass by default', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: DatePickerBottomSheet())),
      );
      await tester.tap(find.byType(TextFormField));
      await tester.pumpAndSettle();

      expect(find.byType(CalendarDatePicker), findsOneWidget);
      expect(find.byType(GlassSurface), findsNothing);
    });

    testWidgets('selects a date on the glass calendar', (tester) async {
      final controller = TextEditingController();
      String? changed;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DatePickerBottomSheet(
              controller: controller,
              useGlass: true,
              firstDate: DateTime(2030, 1, 1),
              lastDate: DateTime(2030, 1, 31),
              onChanged: (value) => changed = value,
            ),
          ),
        ),
      );
      controller.text = '10-01-2030';
      await tester.tap(find.byType(TextFormField));
      await tester.pumpAndSettle();

      expect(find.byType(GlassSurface), findsOneWidget);
      await tester.tap(find.text('20'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byType(GlassButton));
      await tester.tap(find.byType(GlassButton));
      await tester.pumpAndSettle();

      expect(controller.text, '20-01-2030');
      expect(changed, '20-01-2030');
      expect(find.byType(CalendarDatePicker), findsNothing);
    });

    testWidgets('glass sheet fits a small landscape screen', (tester) async {
      tester.view.physicalSize = const Size(568, 320);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: DatePickerBottomSheet(useGlass: true)),
        ),
      );
      await tester.tap(find.byType(TextFormField));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();
      expect(find.byType(CalendarDatePicker), findsNothing);
    });

    testWidgets(
      'selects a date on Android with both standard and glass sheets',
      variant: TargetPlatformVariant.only(TargetPlatform.android),
      (tester) async {
        final standardController = TextEditingController(text: '10-01-2030');
        final glassController = TextEditingController(text: '10-01-2030');

        await tester.pumpWidget(
          MaterialApp(
            home: MediaQuery(
              data: const MediaQueryData(padding: EdgeInsets.only(bottom: 48)),
              child: Scaffold(
                body: Column(
                  children: [
                    DatePickerBottomSheet(
                      controller: standardController,
                      labelText: 'Standard',
                      firstDate: DateTime(2030, 1, 1),
                      lastDate: DateTime(2030, 1, 31),
                    ),
                    DatePickerBottomSheet(
                      controller: glassController,
                      labelText: 'Liquid Glass',
                      useGlass: true,
                      firstDate: DateTime(2030, 1, 1),
                      lastDate: DateTime(2030, 1, 31),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

        // Standard sheet keeps the confirm button above bottom system insets.
        await tester.tap(find.text('Standard'));
        await tester.pumpAndSettle();
        expect(find.byType(SafeArea), findsOneWidget);
        await tester.tap(find.text('15'));
        await tester.tap(find.text('Accept'));
        await tester.pumpAndSettle();
        expect(standardController.text, '15-01-2030');

        // Liquid Glass sheet uses the Flutter imitation on Android.
        await tester.tap(find.text('Liquid Glass'));
        await tester.pumpAndSettle();
        expect(find.byType(GlassSurface), findsOneWidget);
        await tester.tap(find.text('20'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byType(GlassButton));
        await tester.tap(find.byType(GlassButton));
        await tester.pumpAndSettle();
        expect(glassController.text, '20-01-2030');
      },
    );
  });
}
