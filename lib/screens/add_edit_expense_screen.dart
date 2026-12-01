// Add/Edit placeholder for Milestone 1 — real Form + validators in M2.
// Keeps the 4-screen navigation complete without jumping ahead.
import 'package:flutter/material.dart';

class AddEditExpenseScreen extends StatelessWidget {
  const AddEditExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add expense')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Form comes in Milestone 2.'),
            Divider(color: Colors.black),
            Text('Field: title'),
            Divider(color: Colors.black),
            Text('Field: amount'),
            Divider(color: Colors.black),
            Text('Field: category'),
            Divider(color: Colors.black),
            Text('Field: date (e.g. 5 Dec 2026)'),
          ],
        ),
      ),
    );
  }
}
