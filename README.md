# BelanjaTrack

A daily expense tracker built with Flutter. It lists your expenses, shows the
total spent per category, and keeps your data after the app is closed.

Topic #6, Team ERROR404.

## Features

- Expense list with search by title, category filter chips and sorting
  (newest, highest amount, name)
- Total per category (Food, Transport, Print, Misc)
- Expense detail page
- Add/edit form with validation (title required, amount must be more than 0)
- Saved on the device with `shared_preferences`, so expenses survive a restart.
  On first launch the app shows sample data.
- Bottom navigation with Expenses and About tabs

## Running it

```
flutter pub get
flutter run
```

Run the tests with:

```
flutter test
```

## Project structure

| Path | What it is |
|------|------------|
| `lib/main.dart` | App entry point and theme |
| `lib/shell_screen.dart` | Bottom navigation; holds the expense list and saves every change |
| `lib/services/storage_service.dart` | Loads and saves expenses as JSON |
| `lib/models/expense.dart` | The `Expense` model and the category list |
| `lib/data/sample_expenses.dart` | Sample data for the first launch |
| `lib/screens/` | List, detail, add/edit and About screens |
| `lib/widgets/expense_card.dart` | The card used in the list and detail screens |

## Team

| Member | Part |
|--------|------|
| Imran Hakim bin Mohd Norhisham (2317783) | List, search, sort |
| Nik Muhammad Izzat bin Shamsul Zuhairi (2312511) | Detail, delete |
| Ahmad Norzakwan bin Norhardi (2317819) | Add/edit form |
| Mohamad Harith Nazmi bin Mohd Jefri (2315437) | Shell, storage, About |

See [CONTRIBUTING.md](CONTRIBUTING.md) for how the team works on the repo.
