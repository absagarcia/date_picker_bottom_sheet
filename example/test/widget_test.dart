import 'package:date_picker_bottom_sheet/date_picker_bottom_sheet.dart';
import 'package:date_picker_bottom_sheet_example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the standard and the glass picker', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(DatePickerBottomSheet), findsNWidgets(2));
    expect(find.text('Standard'), findsOneWidget);
    expect(find.text('Liquid Glass'), findsOneWidget);
  });
}
