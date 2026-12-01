// Dummy data for Milestone 1 — the 5 sample items from the Topic 6 sheet.
import '../models/expense.dart';

const List<Expense> sampleExpenses = [
  Expense(
    id: '1',
    title: 'Mamak dinner',
    amount: 12.00,
    category: 'Food',
    date: '3 Dec 2026',
    note: '',
  ),
  Expense(
    id: '2',
    title: 'Bus to Gombak',
    amount: 2.50,
    category: 'Transport',
    date: '3 Dec 2026',
    note: 'weekly pass short',
  ),
  Expense(
    id: '3',
    title: 'Printing lab sheet',
    amount: 3.20,
    category: 'Print',
    date: '4 Dec 2026',
    note: '12 pages',
  ),
  Expense(
    id: '4',
    title: 'Grocery run',
    amount: 18.70,
    category: 'Food',
    date: '4 Dec 2026',
    note: 'eggs + rice',
  ),
  Expense(
    id: '5',
    title: 'Locker fee',
    amount: 1.00,
    category: 'Misc',
    date: '5 Dec 2026',
    note: 'locker',
  ),
];
