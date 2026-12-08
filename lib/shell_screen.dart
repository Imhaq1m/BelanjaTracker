// Shell — Week 6 bottom navigation pattern (NavigationBar + IndexedStack).
// Holds the one shared List<Expense> so add/edit/delete/save (M2) hit one place.
// FAB (+) on the List tab is the ONLY way to add (no duplicate Add tab).
import 'package:flutter/material.dart';
import '../data/sample_expenses.dart';
import '../models/expense.dart';
import 'services/storage_service.dart';
import 'screens/expenses_list_screen.dart';
import 'screens/about_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => ShellScreenState();
}

// Public so tests can call addExpense/updateExpense/deleteExpense.
class ShellScreenState extends State<ShellScreen> {
  int _tab = 0;

  // Own copy so M2 can add/remove (Week 5 lab Step 1 pattern).
  List<Expense> _expenses = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  // Core item 4: use the saved list if there is one, else the sample data.
  Future<void> _load() async {
    final saved = await StorageService.loadExpenses();
    if (!mounted) return;
    setState(() {
      _expenses = saved ?? List.of(sampleExpenses);
      _loading = false;
    });
  }

  // CRUD for the shared list — every change is saved straight away.
  // To be passed down as callbacks once the group agrees on them.
  Future<void> addExpense(Expense e) async {
    setState(() => _expenses.add(e));
    await StorageService.saveExpenses(_expenses);
  }

  Future<void> updateExpense(Expense e) async {
    setState(() {
      final i = _expenses.indexWhere((x) => x.id == e.id);
      if (i != -1) _expenses[i] = e;
    });
    await StorageService.saveExpenses(_expenses);
  }

  Future<void> deleteExpense(Expense e) async {
    setState(() => _expenses.removeWhere((x) => x.id == e.id));
    await StorageService.saveExpenses(_expenses);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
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
