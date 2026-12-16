# MINUM: Water Tracker

CSCI 4311 Mobile Application Development, Section 1 · Topic #10 Water Tracker

MINUM logs the glasses of water you drink each day and shows your progress toward a daily goal.

## How to run

1. Install Flutter (stable) and start an Android emulator.
2. In the project folder run `flutter pub get`, then `flutter run`.

## Features

- [ ] 1. Four screens: Logs list, Log detail, Add/Edit form, About (bottom nav + Navigator)
- [ ] 2. Model class `WaterLog` with 6 fields, list held in state
- [ ] 3. Full CRUD, delete with a confirm dialog
- [ ] 4. Data survives a restart (shared_preferences)
- [ ] 5. Search by note or date + filter chips (All / Goal met / Below goal)
- [ ] 6. Form validation: glasses 0–30, goal 1–20, one log per day
- [ ] 7. Custom widget `WaterProgress` on list cards and the detail screen
- [ ] Twist: progress toward a daily goal
- [ ] E3 Stats card: average glasses per day, days goal met, total litres
- [ ] E4 Swipe to delete + Undo SnackBar
- [ ] E8 Goal badge: Goal met / Almost / Low

## Contribution

| Member | Matric | Built |
| --- | --- | --- |
| Mohammad Salehuddin bin Iwan | 2316587 | Model, storage, bottom-nav shell, E3 stats card, README |
| Muhammad Adli bin Mohamad Tamrin | 2314323 | List screen, search + filter, WaterProgress widget, UI polish |
| Rusyaidi bin Mohd Husni | 2310491 | Add/Edit form, validation, E8 goal badge |
| Muhamad Imran Husaini bin Munshi | 2314889 | Detail screen, delete confirm, E4 swipe + Undo, About screen |