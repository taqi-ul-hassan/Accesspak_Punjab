# AccessPak Punjab

AccessPak Punjab is a Flutter application for discovering place-specific accessibility information across Punjab, Pakistan. It focuses on venue search, facility checklists, evidence-aware reports, and local review workflows.

Live web app: [accesspak.web.app](https://accesspak.web.app/). This deployment uses the local-first directory; reports and preferences remain on the current device.

## Run locally

Install Flutter/Dart for this project, then run from the repository root:

```powershell
flutter pub get
flutter run -d chrome
```

For an Android emulator or connected device:

```powershell
flutter devices
flutter run -d <device-id>
```

No account is required for the local directory. The app stores places, reports, review decisions, bookmarks, and settings in Hive on the current device. This build does not sync directory reports to Firebase or share local records across devices.

## Main workflows

- Explore places with name, city, address, category, and venue-specific facility filters.
- Browse coordinate-backed venues on a map or as a list.
- Save venues and view facility details, evidence dates, and related images.
- Add a place and submit an observation with notes, source, date, and optional photo.
- Review and approve/reject local reports with a reason.
- Use English or Urdu, dark theme, scalable text, privacy/help information, and JSON backup/restore.

## Data and evidence

The bundled seed contains 90 places across 22 cities. Venue profiles determine which checks apply. A missing facility observation is `Needs verification`; it is not inferred as available or unavailable. User-requested sample scenarios are not independent on-site observations and must not be presented as verified evidence. Venue identity imagery is separate from facility evidence imagery.

## Architecture status

The current application is a local-first Flutter/Hive prototype. Firebase package/configuration groundwork remains in the repository, but a centralized cloud repository, report synchronization, account system, and shared moderation workflow are not active in this version. Firestore report access is denied by the current rules until an AccessPak-specific cloud workflow is implemented and emulator-tested.

Assignment-specific student authentication and academic modules have been moved out of the app source to `archive/assignments_3_4/`. The active application contains no student login, university hub, course records, attendance/results screens, or academic push-notification triggers.

## Verification

```powershell
dart format lib test
flutter analyze
flutter test
flutter build web
```

Check `docs/PROGRESS.md` for the latest verified results and known issues. A successful build alone does not prove that the app renders correctly in a browser.
