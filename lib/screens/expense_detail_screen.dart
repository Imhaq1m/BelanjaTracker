// Detail screen — Week 6 pattern (like CourseDetailScreen).
// Simple labels only. Reuses ExpenseCard (2nd place for core item 7).
import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../widgets/expense_card.dart';

class ExpenseDetailScreen extends StatelessWidget {
  final Expense expense;

  const ExpenseDetailScreen({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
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
            Row(
              children: [
                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Edit comes in Milestone 2')),
                    );
                  },
                  child: const Text('Edit'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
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
