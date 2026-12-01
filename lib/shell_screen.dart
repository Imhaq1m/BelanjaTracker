// Shell — Week 6 bottom navigation pattern (NavigationBar + IndexedStack).
// Holds the one shared List<Expense> so add/edit/delete/save (M2) hit one place.
// FAB (+) on the List tab is the ONLY way to add (no duplicate Add tab).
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

  // Own copy so M2 can add/remove (Week 5 lab Step 1 pattern).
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
