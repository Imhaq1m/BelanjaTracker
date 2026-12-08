import 'dart:convert';

import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/shell_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Tall test screen so every expense in the list is built, not just the
// ones that fit in the default 800x600 view.
Future<void> pumpShell(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 2000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MaterialApp(home: ShellScreen()));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows saved expenses instead of sample data on start',
      (tester) async {
    const saved = Expense(
      id: 'a1',
      title: 'Nasi lemak',
      amount: 4.50,
      category: 'Food',
      date: '8 Dec 2026',
    );
    SharedPreferences.setMockInitialValues({
      'expenses': jsonEncode([saved.toJson()]),
    });

    await pumpShell(tester);

    expect(find.text('Nasi lemak'), findsOneWidget);
    expect(find.text('Mamak dinner'), findsNothing);
  });

  testWidgets('shows sample data on first launch', (tester) async {
    SharedPreferences.setMockInitialValues({});

    await pumpShell(tester);

    expect(find.text('Mamak dinner'), findsOneWidget);
  });
}
