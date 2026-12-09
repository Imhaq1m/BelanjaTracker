// Storage — core item 4 (data survives a full restart), brief Sec 12.
// Saves the whole expense list as one JSON string in shared_preferences.
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/expense.dart';

class StorageService {
  static const _key = 'expenses';

  /// Returns the saved list, or null if nothing was saved yet
  /// (or the saved data is unreadable) — the shell then uses sample data.
  static Future<List<Expense>?> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((j) => Expense.fromJson(j as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }

  static Future<void> saveExpenses(List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(expenses.map((e) => e.toJson()).toList());
    await prefs.setString(_key, raw);
  }
}
