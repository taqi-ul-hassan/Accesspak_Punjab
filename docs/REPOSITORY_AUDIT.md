# Repository audit

Updated 2026-12-16. The working tree has no `.git` directory. The recoverable source package is `D:/Mobile_App_Development/AccessPak_Punjab_phase1_source.zip`. Flutter 3.47.4 and Dart 3.13.3 were detected.

The active entry is `lib/main.dart`. The feature folders contain screen widgets, with some files still joined by Dart `part` declarations. Hive persists the venue snapshot, reports, bookmarks and preferences. Seed import reads `assets/accesspak_places_seed_v3.json`. `flutter_map` shows venue coordinates. Firestore and Firebase Core are dependencies, but app startup does not initialize a shared cloud repository. `firestore.rules` permits public place reads and admin-claim writes. Report and Storage writes are denied. Archived coursework is outside active source.

Existing screens cover directory search, map, venue detail, saved places, reports, local review, add place, settings and backup. The map is now the landing tab. Its search, city picker and facility filter operate over the local 90-place snapshot. Marker clustering, current location, authenticated contributions, business workflows and secure administration need implementation.

Baseline before this milestone had six passing widget tests and a passing web build. After the map change, Flutter analysis and all six widget tests passed. Android assembly and native accessibility verification have not been completed. The previous Android attempt was interrupted when system-drive free space became low.
