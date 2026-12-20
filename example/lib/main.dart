import 'dart:developer';

import 'package:date_picker_bottom_sheet/date_picker_bottom_sheet.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const ExampleScreen(),
    );
  }
}

class ExampleScreen extends StatelessWidget {
  const ExampleScreen({super.key});

  static String? _validate(String? value) =>
      value == null || value.isEmpty ? 'Please select a date' : null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('DatePickerBottomSheet'),
        backgroundColor: Colors.transparent,
      ),
      // A colorful background, so the glass has something to refract.
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE0B2),
              Color(0xFFF8BBD0),
              Color(0xFFB39DDB),
              Color(0xFF80DEEA),
            ],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              DatePickerBottomSheet(
                labelText: 'Standard',
                validator: _validate,
                onChanged: (value) => log('Selected date: $value'),
              ),
              const SizedBox(height: 24),
              DatePickerBottomSheet(
                labelText: 'Liquid Glass',
                useGlass: true,
                validator: _validate,
                onChanged: (value) => log('Selected date (glass): $value'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
