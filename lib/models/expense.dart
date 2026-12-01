// Expense model — Week 4 pattern (like Course) + Sec 12 toJson/fromJson.
// Only plain Dart, no packages.
class Expense {
  final String id; // DateTime.now().millisecondsSinceEpoch.toString()
  final String title; // e.g. "Mamak dinner"
  final double amount; // e.g. 12.00, must be > 0
  final String category; // Food | Transport | Print | Misc (sheet §2)
  final String date; // e.g. "5 Dec 2026" (String, no package needed)
  final String note; // e.g. "12 pages", may be empty

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.note = '',
  });

  Expense copyWith({
    String? title,
    double? amount,
    String? category,
    String? date,
    String? note,
  }) {
    return Expense(
      id: id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'amount': amount,
        'category': category,
        'date': date,
        'note': note,
      };

  factory Expense.fromJson(Map<String, dynamic> j) => Expense(
        id: j['id'] as String,
        title: j['title'] as String,
        amount: (j['amount'] as num).toDouble(),
        category: j['category'] as String,
        date: j['date'] as String,
        note: j['note'] ?? '',
      );
}

// Fixed categories — Topic 6 sheet: dropdown and chips must agree.
const List<String> categories = [
  'Food',
  'Transport',
  'Print',
  'Misc',
];
