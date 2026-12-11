import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/expense_card.dart';
import 'add_edit_expense_screen.dart';

class ExpenseDetailScreen extends StatefulWidget {
  final Expense expense;

  const ExpenseDetailScreen({super.key, required this.expense});

  @override
  State<ExpenseDetailScreen> createState() => _ExpenseDetailScreenState();
}

class _ExpenseDetailScreenState extends State<ExpenseDetailScreen> {
  Expense? _updatedExpense;

  Expense get expense => _updatedExpense ?? widget.expense;

  Future<void> _editExpense(BuildContext context) async {
    final updatedExpense = await Navigator.push<Expense>(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditExpenseScreen(expense: expense),
      ),
    );

    if (updatedExpense != null && context.mounted) {
      setState(() => _updatedExpense = updatedExpense);
    }
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete expense?'),
        content: Text('Delete "${expense.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<Object?>(
      canPop: _updatedExpense == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _updatedExpense != null) {
          Navigator.pop(context, _updatedExpense);
        }
      },
      child: _buildDetails(context),
    );
  }

  Widget _buildDetails(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(expense.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExpenseCard(expense: expense, onTap: () {}),
            const Divider(color: Colors.black),
            Text('Title: ${expense.title}'),
            const Divider(color: Colors.black),
            Text('Amount: RM ${expense.amount.toStringAsFixed(2)}'),
            const Divider(color: Colors.black),
            Text('Category: ${expense.category}'),
            const Divider(color: Colors.black),
            Text('Date: ${expense.date}'),
            const Divider(color: Colors.black),
            Text('Note: ${expense.note.isEmpty ? '-' : expense.note}'),
            const Divider(color: Colors.black),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () => _editExpense(context),
                  child: const Text('Edit'),
                ),
                OutlinedButton(
                  onPressed: () => _confirmDelete(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  child: const Text('Delete'),
                ),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context, _updatedExpense),
                  child: const Text('Back'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
