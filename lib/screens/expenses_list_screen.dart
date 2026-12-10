import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/expense_card.dart';
import 'add_edit_expense_screen.dart';
import 'expense_detail_screen.dart';

class ExpensesListScreen extends StatefulWidget {
  final List<Expense> expenses;
  // Wired by the shell once it passes its CRUD methods down.
  // Null-safe: with no callbacks the list still reads and filters fine.
  final ValueChanged<Expense>? onAdd;
  final ValueChanged<Expense>? onUpdate;
  final ValueChanged<Expense>? onDelete;

  const ExpensesListScreen({
    super.key,
    required this.expenses,
    this.onAdd,
    this.onUpdate,
    this.onDelete,
  });

  @override
  State<ExpensesListScreen> createState() => _ExpensesListScreenState();
}

class _ExpensesListScreenState extends State<ExpensesListScreen> {
  String _sort = 'Newest';
  String _query = '';
  String _filter = 'All';

  double _totalFor(String c) => widget.expenses
      .where((e) => e.category == c)
      .fold(0.0, (s, e) => s + e.amount);

  List<Expense> get _shown {
    final q = _query.trim().toLowerCase();
    final filtered = widget.expenses.where((e) {
      final matchQ = q.isEmpty || e.title.toLowerCase().contains(q);
      final matchC = _filter == 'All' || e.category == _filter;
      return matchQ && matchC;
    }).toList();
    switch (_sort) {
      case 'Highest amount':
        filtered.sort((a, b) => b.amount.compareTo(a.amount));
      case 'Name':
        filtered.sort((a, b) => a.title.compareTo(b.title));
      default:
        // Sample data is oldest-first, so newest is the reverse.
        return filtered.reversed.toList();
    }
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final foodTotal = _totalFor('Food');
    final miscTotal = _totalFor('Misc');
    final shown = _shown;
    final isFiltering = _query.trim().isNotEmpty || _filter != 'All';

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
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Search title...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
            child: Wrap(
              spacing: 8,
              children: ['All', ...categories].map((c) {
                return ChoiceChip(
                  label: Text(c),
                  selected: _filter == c,
                  onSelected: (_) => setState(() => _filter = c),
                );
              }).toList(),
            ),
          ),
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
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'Items: ${shown.length}/${widget.expenses.length} · Sort: $_sort\n'
              'Totals: ${categories.map((c) => '$c RM ${_totalFor(c).toStringAsFixed(2)}').join(' · ')}',
            ),
          ),
          const Divider(color: Colors.black),
          Expanded(
            child: shown.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.receipt_long_outlined, size: 48),
                        const SizedBox(height: 8),
                        Text(isFiltering
                            ? 'No match — try another search'
                            : 'No expenses yet'),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: shown.length,
                    itemBuilder: (context, index) {
                      final expense = shown[index];
                      return ExpenseCard(
                        expense: expense,
                        onTap: () async {
                          // Detail returns true on delete, or an Expense on edit.
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExpenseDetailScreen(
                                  expense: expense),
                            ),
                          );
                          if (result == true) {
                            widget.onDelete?.call(expense);
                          } else if (result is Expense) {
                            widget.onUpdate?.call(result);
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Form pops the new Expense on save, null on cancel.
          final result = await Navigator.push<Expense>(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditExpenseScreen(),
            ),
          );
          if (result != null) widget.onAdd?.call(result);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
