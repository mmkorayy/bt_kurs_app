# Bookpal mobile app (Flutter): design

Date: 2026-12-02

## Intent and why

In lesson 10 (24.11) the teacher started a phone app for Ritma (`../ritma-for-individual/android/`, read-only reference) in three steps: a Docker dev environment (PR #20), a design system (`docs/design-system.md`, module `core/designsystem`, PR #21) and a "Bugün" (Today) screen with sample data (PR #22). Bookpal follows the course, so it gets the same three steps.

Koray's goal is **not** to learn Flutter or to use the app on his phone. It is to build it with Claude as quickly and smoothly as possible, following the teacher's structure. So: stay close to the teacher's steps and screen, keep scope small, and prefer whatever gets a working, checked result fastest.

Success: inside Docker, `flutter test` passes and an Android APK builds; the Today screen runs in a browser (Flutter web) and looks like Bookpal; the web app and backend are untouched.

## Decisions (Koray's)

- **Flutter**, not Kotlin + Compose (Koray chose it after hearing that Kotlin would mirror the teacher's code more directly). Flutter and Dart are new tools for the repo; Koray approved them.
- The app lives in **`mobile/`** at the repo root (next to `frontend/` and `backend/`). The teacher uses `android/`, but a Flutter project has its own `android/` (and later `ios/`) inside, so `mobile/` avoids `android/android/` and says what the folder is.
- The look is **Bookpal's own web look** (option J), not a new mobile look like the teacher's pastel/3D one.
- The same three steps as the teacher, in that order, with the design system shown in a Claude Artifact first and approved by Koray before it is coded (the teacher did the same).

## Goals

1. **Dev environment in Docker.** Mirror the teacher: `.devcontainer/` at the repo root with a `Dockerfile`, `docker-compose.yml` (service `android`, repo mounted, a named volume for the Flutter/Gradle/pub caches, one spare host port published for the web preview) and `devcontainer.json`. The image has the Flutter SDK and the Android SDK (platform + build tools) so it can run `flutter test`, `flutter build apk --debug` and `flutter build web`. Commands run as `docker compose exec android flutter ...` from `.devcontainer/`.
2. **Design system** in `mobile/lib/design_system/`: tokens taken from `frontend/src/styles/tokens.css` (same hex values, same names where possible), a `ThemeData` built from them, and the components the Today screen needs: primary button (terracotta pill), secondary/ghost button, status chip (scheduled / completed / cancelled, plus a "soon" state), next-appointment card, appointment row, day strip, floating toolbar. A gallery screen shows them all (the teacher had one for checking).
3. **Today screen** in `mobile/lib/today/` with sample data, behaving like the teacher's:
   - header "Bugün" + long Turkish date, a Monday-first week strip with a dot on days that have appointments; tapping a day selects it ("Seçili gün" title);
   - "Sıradaki" card: the earliest scheduled appointment of the selected day, remaining time ("25 dk kaldı", "1 sa 30 dk kaldı", "Şimdi"; another day shows the date), highlighted at 15 minutes or less; flow "Seansı başlat" → "Seans sürüyor" → "Tamamla" (marks it completed, the card moves to the next);
   - "Günün kalanı": the other appointments of that day sorted by start time, each with the client's initial, `14:00–15:00` time range and status chip; the "soon" chip shows when a scheduled one starts within 60 minutes;
   - floating toolbar at the bottom with "Bugün", "Hafta", "+ Randevu" (middle), "Danışanlar"; only "Bugün" works, the rest do nothing yet; tapping a row does nothing yet either (the teacher's long-press "toggle done" is left out);
   - remaining time refreshes every minute.
   The logic (next appointment, remaining text, soon / starting-soon, week of a date) is plain Dart functions with unit tests, separate from the widgets, like the teacher's `TodayLogic.kt`.

## Non-goals

- No backend connection, login or real data (the teacher didn't either). Sample data only, built relative to "now" like the teacher's `SampleData.kt` so every state is visible.
- No dark theme (Bookpal is light-only).
- No bottom sheet, appointment form, notes, week or clients screens (the teacher's next steps; later lessons).
- No iOS build, no emulator inside Docker, no release signing, no Play Store.
- No changes to `frontend/` or `backend/`.

## Anti-goals

- It must not look like Ritma's pastel/3D app: it should read as Bookpal (peach-to-mint background, teal, terracotta, pill buttons, Georgia serif logo/headings).
- No library beyond what Flutter's SDK ships (`flutter`, `flutter_test`, `intl` for Turkish date names if `DateFormat` is needed) without asking Koray.

## Constraints

- Koray's PC is x86-64 Linux with Docker 29; no Flutter, Android SDK, `adb` or emulator on the host, and no Node. Everything builds in the container.
- Text people see is Turkish; file, folder, class names are English ASCII (Bookpal rule).
- Touch targets at least 48dp (Android's size; the web uses 44px).
- Dates as local `DateTime`/`YYYY-MM-DD`; never shift days through UTC.
- Status names follow the API (`scheduled`, `completed`, `cancelled`) so a later backend connection maps directly; labels "Planlandı", "Tamamlandı", "İptal", and "Yaklaşıyor" for the soon state.
- Work on branch `feat/android-flutter`, commit after each plan task, one PR at the end that Koray merges. Update README's "Kullanılan teknolojiler" and run commands (Flutter, Docker).

## Approaches considered

- **Kotlin + Jetpack Compose** (the teacher's stack): the teacher's working code would be a near line-by-line guide; needs a host emulator to see screens. Recommended by Claude for speed; not chosen.
- **Flutter** (chosen): one code base for Android and iOS, and it runs in a browser, so screens can be checked without an emulator; the teacher's Kotlin is a guide only, everything is translated.
- Look: **Bookpal's web look** (chosen) vs a new mobile look like the teacher's (one more design round).

## How screens are checked

`flutter build web` (or `flutter run -d web-server`) in the container, served on a spare host port (3123 to 3127 worked on this machine; 3128 is a proxy), opened in the browser pane, checked at phone width (360-412 px) with a screenshot. The APK is built in the container to show it builds; installing it on an emulator or phone is optional and Koray's choice.

## Left to the builder

- Flutter version and base image (pin an exact, recent stable version; an image with Flutter + Android SDK preinstalled is fine if it is a well-known one, otherwise install in the Dockerfile like the teacher).
- Exact token names in Dart, widget split into files, test names.
- How the gallery screen is reached (e.g. a debug-only route or a separate `main_gallery.dart`).
- Font: Georgia is not available on Android; pick the closest bundled serif (Android's `serif` / Noto Serif) without downloading font files, and note it.
