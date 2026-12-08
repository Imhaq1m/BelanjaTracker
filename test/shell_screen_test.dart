import 'dart:convert';

import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/services/storage_service.dart';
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

  group('changing the list', () {
    const lunch = Expense(
      id: 'a1',
      title: 'Nasi lemak',
      amount: 4.50,
      category: 'Food',
      date: '8 Dec 2026',
    );
    const bus = Expense(
      id: 'b2',
      title: 'Bus to Gombak',
      amount: 2.50,
      category: 'Transport',
      date: '8 Dec 2026',
    );

    // Start every test from a saved list of one expense: lunch.
    setUp(() {
      SharedPreferences.setMockInitialValues({
        'expenses': jsonEncode([lunch.toJson()]),
      });
    });

    ShellScreenState shell(WidgetTester tester) =>
        tester.state<ShellScreenState>(find.byType(ShellScreen));

    testWidgets('addExpense shows the new expense and saves it',
        (tester) async {
      await pumpShell(tester);

      await shell(tester).addExpense(bus);
      await tester.pump();

      expect(find.text('Bus to Gombak'), findsOneWidget);
      final saved = await StorageService.loadExpenses();
      expect(saved!.map((e) => e.id), ['a1', 'b2']);
    });

    testWidgets('updateExpense replaces the expense with the same id and saves',
        (tester) async {
      await pumpShell(tester);

      await shell(tester).updateExpense(lunch.copyWith(title: 'Roti canai'));
      await tester.pump();

      expect(find.text('Roti canai'), findsOneWidget);
      expect(find.text('Nasi lemak'), findsNothing);
      final saved = await StorageService.loadExpenses();
      expect(saved!.single.title, 'Roti canai');
    });

    testWidgets('deleteExpense removes the expense and saves', (tester) async {
      await pumpShell(tester);

      await shell(tester).deleteExpense(lunch);
      await tester.pump();

      expect(find.text('Nasi lemak'), findsNothing);
      expect(await StorageService.loadExpenses(), isEmpty);
    });
  });
}
