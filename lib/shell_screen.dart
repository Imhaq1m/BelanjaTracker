// Single source of truth for expenses; add/edit/delete/save land here in M2.
import 'package:flutter/material.dart';
import '../data/sample_expenses.dart';
import '../models/expense.dart';
import 'screens/expenses_list_screen.dart';
import 'screens/about_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _tab = 0;

  // Writable copy so M2 mutations don't touch the shared const list.
  late List<Expense> _expenses;

  @override
  void initState() {
    super.initState();
    _expenses = List.of(sampleExpenses);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          ExpensesListScreen(expenses: _expenses),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.list_outlined),
              selectedIcon: Icon(Icons.list),
              label: 'Expenses'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'About'),
        ],
      ),
    );
  }
}
