// Shared model: Shell, list, detail, form and storage use these exact field names.
class Expense {
  final String id;
  final String title;
  final double amount; // must be > 0 (form validates this)
  final String category; // one of `categories` below
  final String date; // plain String to avoid extra date packages
  final String note;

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

// Keep in sync with the form dropdown and the list filter chips.
const List<String> categories = [
  'Food',
  'Transport',
  'Print',
  'Misc',
];
