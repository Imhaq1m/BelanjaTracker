# BelanjaTracker

BelanjaTracker is a simple Flutter app for keeping track of daily spending.
You can see all your expenses in one list, check how much you spent in each
category, and your data is still there after you close the app.

This is our project for Topic #6, by Team ERROR404.

## What it does

- Shows a list of expenses that you can search by title, filter by category
  and sort by newest, highest amount or name
- Shows the total spent for each category (Food, Transport, Print, Misc)
- Opens a detail page when you tap an expense
- Has a form for adding or editing an expense. The title can't be empty and
  the amount has to be more than 0.
- Saves expenses on the device with `shared_preferences`. The first time you
  open the app it shows some sample data.
- Has two tabs at the bottom: Expenses and About

## How to run it

Get the packages first:

```
flutter pub get
```

Then run it in Chrome:

```
flutter run -d chrome
```

Or on the Android emulator:

```
flutter emulators --launch Medium_Phone_API_37.0
flutter run
```

## Where things are

| Path | What's in it |
|------|--------------|
| `lib/main.dart` | Starts the app and sets the theme |
| `lib/shell_screen.dart` | The bottom tabs. It also holds the expense list and saves it after every change. |
| `lib/services/storage_service.dart` | Loads and saves the expenses as JSON |
| `lib/models/expense.dart` | The `Expense` class and the list of categories |
| `lib/data/sample_expenses.dart` | Sample expenses for the first launch |
| `lib/screens/` | The list, detail, add/edit and About screens |
| `lib/widgets/expense_card.dart` | The card used in the list and on the detail page |

## Team

| Member | Part |
|--------|------|
| Imran Hakim bin Mohd Norhisham (2317783) | List, search and sort |
| Nik Muhammad Izzat bin Shamsul Zuhairi (2312511) | Detail and delete |
| Ahmad Norzakwan bin Norhardi (2317819) | Add/edit form |
| Mohamad Harith Nazmi bin Mohd Jefri (2315437) | Shell, storage and About |

How we work together on the repo is in [CONTRIBUTING.md](CONTRIBUTING.md).
