# Contributing — BelanjaTrack (ERROR404)

4 members, 1 repo. Follow this so nobody breaks anyone else's screen.

## File ownership

| Who | Owns (only you edit) |
|-----|----------------------|
| M1 Imran | `lib/screens/expenses_list_screen.dart` |
| M2 Izzat | `lib/screens/expense_detail_screen.dart` |
| M3 Zakwan | `lib/screens/add_edit_expense_screen.dart` |
| M4 Harith | `lib/shell_screen.dart`, `lib/services/`, `lib/screens/about_screen.dart`, `README.md` |

**Frozen — nobody touches without group agreement:**
`lib/models/expense.dart`, `lib/data/sample_expenses.dart`,
`lib/widgets/expense_card.dart`, `lib/main.dart`

## BEFORE coding (2 min)

- [ ] Source Control → **Pull** (or Sync). Never skip.
- [ ] Check group chat: anyone editing your file or a shared file? If yes, agree first.
- [ ] Confirm you're on **your branch** (`m1-list` / `m2-detail` / `m3-form` / `m4-shell`), not `main`.

## DURING coding

- [ ] Touch **only your files**.
- [ ] Need a new constructor parameter or model change? **Stop, message the group first.**
- [ ] Screens talk via `Navigator.push` arguments and `pop` results only —
  never import another member's screen to grab state.
- [ ] Keep VS Code **Problems panel at 0 errors**.

## AFTER coding (3 min)

- [ ] Problems = 0 errors + app runs in Chrome (F5). Red = don't push.
- [ ] Commit with a real message (`List: add search filter`, not `update`).
- [ ] Push **your branch**, then message the group: "pushed `<branch>`, ready to merge".
- [ ] Only Imran merges branches into `main`.

## WHEN IT GOES WRONG

- **Push rejected / "behind remote"** → someone pushed first. Pull, then push again. No work is lost.
- **Both pushed at once** → second person gets rejected. Same fix: pull → push.
- **Conflict markers (`<<<<<<<`)** → don't guess. Call the other person, keep both sides'
  logic, delete markers, confirm Problems = 0, commit. If stuck, push the branch and let
  Imran resolve it.
- **Main is broken after a merge** → last merge gets reverted, everyone re-pulls.
  Nobody piles fixes on top of red `main`.
- **Forgot to pull, coded on old code** → commit yours first, **then** pull, resolve, push.

One line: **pull first, own files only, green panel to push, announce every push.**
