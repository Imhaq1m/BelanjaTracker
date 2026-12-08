import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const lunch = Expense(
    id: 'a1',
    title: 'Nasi lemak',
    amount: 4.50,
    category: 'Food',
    date: '8 Dec 2026',
    note: 'with egg',
  );

  test('load returns null when nothing has been saved yet', () async {
    SharedPreferences.setMockInitialValues({});

    expect(await StorageService.loadExpenses(), isNull);
  });

  test('saved expenses come back the same after load', () async {
    SharedPreferences.setMockInitialValues({});

    await StorageService.saveExpenses([lunch]);
    final loaded = await StorageService.loadExpenses();

    expect(loaded, hasLength(1));
    expect(loaded!.first.id, 'a1');
    expect(loaded.first.title, 'Nasi lemak');
    expect(loaded.first.amount, 4.50);
    expect(loaded.first.category, 'Food');
    expect(loaded.first.date, '8 Dec 2026');
    expect(loaded.first.note, 'with egg');
  });

  test('an empty saved list loads as empty, not as "nothing saved"', () async {
    SharedPreferences.setMockInitialValues({});

    await StorageService.saveExpenses([]);

    expect(await StorageService.loadExpenses(), isEmpty);
  });

  test('broken saved data loads as null instead of crashing', () async {
    SharedPreferences.setMockInitialValues({'expenses': 'not json'});

    expect(await StorageService.loadExpenses(), isNull);
  });
}
