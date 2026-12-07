# MINUM Milestone 1 demo: voice-over script

Video: `minum-milestone1-demo.mp4` (2:00, no sound). Each line fits its time at a normal speaking pace. Start speaking at the time shown.

| Time | Who | On screen | Say |
| --- | --- | --- | --- |
| 0:00 – 0:17 | Salehuddin | Logs list. About tab at 0:09, back to Logs at 0:14 | This is MINUM, our water tracker for CSCI 4311, topic ten. Each card is one day. The bottom bar has two tabs, Logs and About, built in home_shell. IndexedStack keeps both tabs alive when we switch. |
| 0:17 – 0:33 | Adli | Logs list | The list shows five dummy days for now. Each card has a progress bar that fills toward that day's goal. The bar is WaterProgress, our custom widget, and the detail screen uses it too. |
| 0:33 – 0:41 | Imran | 1/12/2026 detail | Tapping a card opens the detail screen. On the first of December we reached eight of eight glasses. |
| 0:43 – 0:52 | Imran | 28/11/2026 detail | On the twenty-eighth of November we drank only three, so the bar stops early and the total is 0.75 litres. |
| 0:54 – 1:04 | Imran | About | The About screen shows the app, the course, our four names with matric numbers, and a tip: eight glasses make two litres. |
| 1:06 – 1:12 | Rusyaidi | + opens Add log | The plus button opens the form. The same screen will also edit a log later. |
| 1:12 – 1:20 | Rusyaidi | Calendar, 2 December | The date comes from a calendar, and future days are greyed out, so you cannot log tomorrow. |
| 1:21 – 1:35 | Rusyaidi | 6 glasses, then the note | Then we enter the glasses drunk and keep the daily goal at eight. The note is optional. Each box has its own TextEditingController, which we free in dispose. |
| 1:37 – 1:43 | Rusyaidi | Glass size, 330 ml | Glass size is a dropdown, so it can only hold a valid value. |
| 1:44 – 1:51 | Rusyaidi | Save message | Save tells us honestly that saving comes in Milestone 2, so nothing is stored yet. |
| 1:51 – 2:00 | Salehuddin | Back on the list | That is Milestone 1: four screens, navigation and dummy data. Next, Milestone 2 adds search, validation, edit, delete and saving. |
