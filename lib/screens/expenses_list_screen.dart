// List screen — Week 4 ListView.builder + E2 sort menu + E3 stats.
// Data comes from Shell. Tap opens detail. Search comes in M2.
// The + button is the ONLY way to add (pushes the form, no Add tab).
import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/expense_card.dart';
import 'add_edit_expense_screen.dart';
import 'expense_detail_screen.dart';

class ExpensesListScreen extends StatefulWidget {
  final List<Expense> expenses;

  const ExpensesListScreen({super.key, required this.expenses});

  @override
  State<ExpensesListScreen> createState() => _ExpensesListScreenState();
}

class _ExpensesListScreenState extends State<ExpensesListScreen> {
  // E2 sort menu: small PopupMenuButton (brief Sec 5).
  String _sort = 'Newest';

  // Twist (Topic 6 sheet §4): total per category, plain Dart.
  double _totalFor(String c) => widget.expenses
      .where((e) => e.category == c)
      .fold(0.0, (s, e) => s + e.amount);

  List<Expense> get _sorted {
    final list = List.of(widget.expenses);
    switch (_sort) {
      case 'Highest amount':
        list.sort((a, b) => b.amount.compareTo(a.amount));
      case 'Name':
        list.sort((a, b) => a.title.compareTo(b.title));
      default: // 'Newest': dummy data is oldest-first, so reverse.
        return list.reversed.toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final foodTotal = _totalFor('Food');
    final miscTotal = _totalFor('Misc');
    final shown = _sorted;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            onSelected: (v) => setState(() => _sort = v),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'Newest', child: Text('Newest')),
              PopupMenuItem(
                  value: 'Highest amount', child: Text('Highest amount')),
              PopupMenuItem(value: 'Name', child: Text('Name')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Stat chips row (twist + E3): "Today RM.." / "Food RM..".
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child:
                      Text('Today RM ${miscTotal.toStringAsFixed(2)}'),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text('Food RM ${foodTotal.toStringAsFixed(2)}'),
                ),
              ],
            ),
          ),
          // Stats card (E3): simple bordered box with labels.
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'Items: ${widget.expenses.length} · Sort: $_sort\n'
              'Totals: ${categories.map((c) => '$c RM ${_totalFor(c).toStringAsFixed(2)}').join(' · ')}',
            ),
          ),
          const Divider(color: Colors.black),
          Expanded(
            // E7 empty state: friendly icon + message when list is empty.
            child: shown.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.receipt_long_outlined, size: 48),
                        SizedBox(height: 8),
                        Text('No expenses yet'),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: shown.length,
                    itemBuilder: (context, index) {
                      final expense = shown[index];
                      return ExpenseCard(
                        expense: expense,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExpenseDetailScreen(
                                  expense: expense),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditExpenseScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
