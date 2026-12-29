# MINUM — CSCI 4311 Group Project

Section 1 · Group <number> · Topic 10 — Water Tracker

MINUM logs the glasses of water you drink each day and shows your progress toward a daily goal.

## Members

1. Mohammad Salehuddin bin Iwan (2316587) — built: WaterLog model, saving with shared_preferences, bottom-nav shell, E3 stats card, README
2. Muhammad Adli bin Mohamad Tamrin (2314323) — built: Logs list screen, search + filter chips, WaterProgress widget, UI polish
3. Rusyaidi bin Mohd Husni (2310491) — built: Add/Edit form, form validation, E8 goal badge
4. Muhamad Imran Husaini bin Munshi (2314889) — built: Log detail screen, delete with confirm dialog, E4 swipe + Undo, About screen

## How to run it

```
flutter pub get
flutter run
```

## Demo videos (unlisted — total ~15 min)

| Member | Demonstrates | Link |
|---|---|---|
| Muhammad Adli | list, daily-goal progress bar (twist), search + filter, empty state | https://www.youtube.com/watch?v=VEKcsL90u_A |
| Rusyaidi | add form + validation, E8 goal badge | https://www.youtube.com/watch?v=0Ksg236Nnks |
| Muhamad Imran Husaini | detail, edit, delete with confirm, E4 swipe + Undo, About | https://www.youtube.com/watch?v=zHKV8U7vgSY |
| Mohammad Salehuddin | bottom navigation, E3 stats card, restart: data still there | https://www.youtube.com/watch?v=tGr5JCi0qgU |

## Features checklist

Core spec:
- [x] 1. Four screens — list, detail, add/edit form, About
- [x] 2. One model class with 5+ fields (`WaterLog`: id, date, glasses, goal, glassSizeMl, note)
- [x] 3. Full CRUD — add, read, edit, delete with confirm dialog
- [x] 4. Data survives a restart (shared_preferences)
- [x] 5. Search / filter on the list (search by note or date; All / Goal met / Below goal)
- [x] 6. Form validation — at least 2 rules (glasses 0–30, goal 1–20, one log per day)
- [x] 7. One custom widget reused in 2 places (`WaterProgress` on list cards and the detail screen)
- [x] Twist: progress toward a daily water goal

Extensions (required: members - 1 = 3):
- [x] E3 Stats card — average glasses per day, days goal met, total litres
- [x] E4 Swipe to delete + Undo SnackBar
- [x] E8 Goal badge — Goal met / Almost / Low

## Contribution table

| Member | Built |
|---|---|
| Mohammad Salehuddin bin Iwan | `models/water_log.dart`, `services/log_storage.dart`, `main.dart`, `screens/home_shell.dart`, `widgets/stats_card.dart`, README |
| Muhammad Adli bin Mohamad Tamrin | `screens/log_list_screen.dart` (list, search, filter, empty state), `widgets/water_progress.dart`, UI polish |
| Rusyaidi bin Mohd Husni | `screens/log_form_screen.dart` (add/edit + validation), `widgets/goal_badge.dart` |
| Muhamad Imran Husaini bin Munshi | `screens/log_detail_screen.dart` (detail + delete confirm), swipe + Undo on the list, `screens/about_screen.dart` |
