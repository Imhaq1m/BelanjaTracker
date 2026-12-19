# BelanjaTracker — CSCI 4311 Group Project

Section 1 · Group ERROR404 · Topic 6 — Expense Tracker

BelanjaTracker is a simple Flutter app for tracking daily expenses and viewing the total spent in each category.

## Members

1. Imran Hakim bin Mohd Norhisham (2317783) — built: expenses list screen, search-as-you-type, category filter chips, sort menu, stats and per-category totals, empty state, and list callbacks to the shell
2. Nik Muhammad Izzat bin Shamsul Zuhairi (2312511) — built: expense detail screen, edit flow from detail, and delete with confirmation dialog
3. Ahmad Norzakwan bin Norhardi (2317819) — built: add/edit expense form, category dropdown, and form validation
4. Mohamad Harith Nazmi bin Mohd Jefri (2315437) — built: app shell and bottom navigation, shared expense state, `shared_preferences` storage, About screen, and README

## How to run it

```
flutter pub get
flutter run
```

## Demo videos (unlisted — total ~15 min)

| Member | Demonstrates | Link |
|---|---|---|
| Imran Hakim bin Mohd Norhisham | list, detail navigation, search, sort & twist | [Watch video](https://youtu.be/NsOq_Z_3nfA) |
| Nik Muhammad Izzat bin Shamsul Zuhairi | edit + delete with confirm | [Watch video](https://youtu.be/VlSgzIFdFdw) |
| Ahmad Norzakwan bin Norhardi | add and edit form + validation | [Watch video](https://youtu.be/VlvXValdQsw) |
| Mohamad Harith Nazmi bin Mohd Jefri | shell, storage, About & restart | [Watch video](https://youtu.be/yzx6Y3XaWDw) |

## Features checklist

Core spec:

- [x] 1. Four screens — list, detail, add/edit form, About
- [x] 2. One model class with 5+ fields
- [x] 3. Full CRUD — add, read, edit, delete with confirm dialog
- [x] 4. Data survives a restart (`shared_preferences`)
- [x] 5. Search / filter on the list
- [x] 6. Form validation — at least 2 rules
- [x] 7. One custom widget reused in 2 places

Extensions (required: members - 1):

- [x] E2 Sort menu — Newest / Highest amount / Name
- [x] E3 Stats card — item count, overall total, and per-category totals
- [x] E7 Empty state — friendly icon and message when no expenses match

## Contribution table

| Member | Built |
|---|---|
| Imran Hakim bin Mohd Norhisham | `lib/screens/expenses_list_screen.dart` — list screen, search, category chips, E2 sort menu, E3 stats/per-category totals, E7 empty state, and add/update/delete callbacks |
| Nik Muhammad Izzat bin Shamsul Zuhairi | `lib/screens/expense_detail_screen.dart` — detail screen, edit flow, and delete confirmation dialog |
| Ahmad Norzakwan bin Norhardi | `lib/screens/add_edit_expense_screen.dart` — add/edit form, field controllers, category dropdown, date handling, and validation |
| Mohamad Harith Nazmi bin Mohd Jefri | `lib/shell_screen.dart`, `lib/services/storage_service.dart`, and `lib/screens/about_screen.dart` — bottom navigation, shared state, persistence, About screen, and README |

## Acknowledgement of AI use

AI-assisted tools were used in preparing this project, including OpenCode with Muse Ember and IDE/web AI assistants used by group members. AI output was reviewed, tested with `flutter analyze`, and run before submission; final responsibility remains with the authors. Individual usage details are recorded in each member's signed KICT Declaration on the Use of AI-Assisted Tools submitted on iTaleem.
