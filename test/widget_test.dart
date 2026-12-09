// App smoke test: the real app starts, loads data and shows both tabs.
import 'package:expense_tracker/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('app starts on the Expenses tab and can switch to About',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ExpenseTrackerApp());
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Expenses'), findsOneWidget);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'About'), findsOneWidget);
  });
}
