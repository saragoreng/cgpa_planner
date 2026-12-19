# CGPA Planner

A Flutter app for planning your semester and seeing where your GPA lands. You add your courses with their credit hours and grades, and the app groups them by semester and works out the GPA for each one.

Built by Group HariMeow for CSCI 4311 Mobile Application Development (Section 1), International Islamic University Malaysia. Topic 11: CGPA Planner.

## How to run

You need Flutter (stable channel) installed, plus an Android emulator, iOS simulator or a phone connected with USB debugging on.

```bash
git clone https://github.com/saragoreng/cgpa_planner.git
cd cgpa_planner
flutter pub get
flutter run
```

To run the tests:

```bash
flutter test
```

On first launch the app shows eight sample courses from a real IIUM semester (2 2024/2025, GPA 3.89 over 18.5 credit hours). Once you add, edit or delete anything, your own list is saved and the samples won't come back.

## Demo videos (unlisted — total ~15 min)

| Member | Demonstrates | Link |
|---|---|---|
| Sara Iman | GPA twist, bottom navigation, data survives a restart | https://youtu.be/hCIQ48lqDuo |
| Sara Khadeja | list screen, semester groups, search as you type, empty state | https://youtu.be/arzDGVrB1-o?is=dPAWV-IFDCAX8Axb |
| Afiqah Najla | detail screen, delete with confirm dialog, stats card, About screen | https://youtu.be/ZglrjJoN6MU?si=uwZdK574k274pVLt |
| Alya Balqis | add form + validation, edit form, swipe to delete + Undo | https://youtu.be/tkethKVNqwE?is=A4puopXEbYrzJj3w |

### Application Overview (2-minute demo)

A short demonstration of the complete CGPA Planner application, covering its main features and fnctionalities.
https://youtube.com/shorts/S6IQhNQXIyQ

## Features

### Core spec

- [x] **1. Four screens.** Course list, course detail, add/edit form and About, connected by a bottom navigation bar (Courses and About tabs) and `Navigator.push` for detail and the form.
- [x] **2. One model class with 5+ fields.** `Course` has `id`, `code`, `name`, `creditHours`, `grade` and `semester`, and the list of courses is held in state on the list screen.
- [x] **3. Full CRUD.** Add with the + button, read on the list and detail screens, edit from the detail screen, and delete from the detail screen after a confirm dialog.
- [x] **4. Data survives a restart.** Saved with `shared_preferences` in `CourseStorage`: loaded once on start, saved after every add, edit and delete.
- [x] **5. Search.** The search box filters the list by course code or name as you type.
- [x] **6. Form validation.** Course code and name are required, credit hours must be a number above 0 and at most 10, a grade must be picked from the dropdown, and the semester must look like `1 2026/2027` with the second year following the first.
- [x] **7. A custom widget reused in two places.** `GradeChip` shows the colour-coded grade on every `CourseTile` in the list and as the badge on the detail screen.

### Topic twist: semester GPA

Each semester group on the list starts with its own GPA, and the overall CGPA (all semesters together) and total credit hours sit at the top of the list. Semesters are listed in date order, oldest first, so `2 2024/2025` comes before `1 2025/2026`. GPA is the sum of (grade point × credit hours) divided by total credit hours, using a `Map<String, double>` lookup of the IIUM grading scale in `lib/services/gpa.dart`:

| Grade | A | A- | B+ | B | B- | C+ | C | D | D- | E | F |
|---|---|---|---|---|---|---|---|---|---|---|---|
| Point | 4.00 | 3.67 | 3.33 | 3.00 | 2.67 | 2.33 | 2.00 | 1.67 | 1.33 | 1.00 | 0.00 |

### Extensions

- [x] **E3 Stats card.** Each semester has a card showing its GPA, total credit hours and number of courses.
- [x] **E4 Swipe to delete + Undo.** Swipe a course to the left to delete it; tap Undo on the SnackBar to put it back in the same spot.
- [x] **E7 Empty state.** A friendly icon and message when there are no courses yet, and a different one when a search finds nothing.
- [x] **E10 About screen.** App description, course details and the team list.

## Project structure

```
lib/
  main.dart                       app entry point and theme
  shell_screen.dart               bottom navigation (Courses / About)
  models/course.dart              Course model with toJson / fromJson
  data/sample_courses.dart        sample courses for first launch
  services/gpa.dart               grade points and GPA calculation
  services/course_storage.dart    save / load with shared_preferences
  screens/courses_screen.dart     list: state, search, semester groups, swipe to delete
  screens/course_detail_screen.dart
  screens/course_form_screen.dart add and edit form with validation
  screens/about_screen.dart
  widgets/course_tile.dart        one course row on the list
  widgets/grade_chip.dart         colour-coded grade badge
  widgets/stats_card.dart         semester GPA, credit hours and course count
  widgets/confirm_delete_dialog.dart
test/
  course_storage_test.dart        save and load round trip
  widget_test.dart                first launch shows sample courses and GPA
```

## Contribution

| Member | Matric no. | What they built |
|---|---|---|
| Sara Iman binti Azhar | 2311252 | Project setup and repo, `Course` model with save/load (`shared_preferences`), GPA calculation, bottom navigation bar with the Courses and About tabs (`shell_screen.dart`), README |
| Sara Khadeja binti M Fazli | 2318982 | Course list screen grouped by semester, search that filters by code or name as you type, reusable `CourseTile` and `GradeChip` widgets, empty state (E7) |
| Afiqah Najla binti Mohd Zahori | 2318072 | Screen routes, course detail screen with `GradeChip` and Edit/Delete buttons, About screen with team details (E10), stats card with semester GPA, total credit hours and course count (E3), two-minute demo recording |
| Alya Balqis binti Che Rahim | 2313684 | Add/edit course form screen (one form for both modes, pre-filled when editing, grade dropdown, validation, returns the result to the list), delete confirmation dialog, swipe to delete with Undo SnackBar (E4) |
