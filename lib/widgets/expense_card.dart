import 'package:flutter/material.dart';
import '../models/expense.dart';

class ExpenseCard extends StatelessWidget {
  final Expense expense;
  final VoidCallback onTap;

  const ExpenseCard({
    super.key,
    required this.expense,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.black),
        borderRadius: BorderRadius.circular(4),
      ),
      child: ListTile(
        leading: const Icon(Icons.receipt_outlined),
        title: Text(expense.title),
        subtitle: Text('${expense.category} · ${expense.date}'),
        trailing: Text('RM ${expense.amount.toStringAsFixed(2)}'),
        onTap: onTap,
      ),
    );
  }
}
