# Test plan

## Current baseline

`flutter analyze` on Flutter 3.47.4 / Dart 3.13.3 failed: undefined `seeds` in `test/widget_test.dart` lines 29, 108 and 120; unnecessary cast warning at `lib/main.dart:371`. A local browser inspection showed HTML/JS served but a blank page without a Flutter canvas/view; startup diagnosis is open. Firestore emulator test sources and notification function tests exist but were not rerun in this audit. Do not describe the suite or build as passing until rerun.

## Coverage plan

### Unit tests

- Place/facility/evidence/report/profile serialization and validation.
- Checklist applicability and version compatibility.
- Status transitions, evidence precedence, supersession, conflict and freshness.
- Profile match with essential unmet criteria and unknown data.
- Search normalization in English, Urdu, Roman Urdu and mixed-script addresses.
- Hive migration/backup restore and sync outbox idempotency.

### Widget tests

- Sign-in validation and verified/unverified loading/error states.
- Search, category/filter, sort, map/list parity and venue details.
- Status/evidence labels without color-only meaning; scenario display separation.
- Report draft, upload progress/failure, retry, review status and correction.
- Keyboard focus, semantic labels, text scaling, dialogs and RTL layouts.

### Integration tests

- Local database first launch, restart, cache and migration.
- Offline report draft → reconnect → sync → review → approved observation.
- Photo path ownership and deletion lifecycle.
- English/Urdu navigation; location/notification permission denied path.
- Backup export/import between supported schema versions.

### Firebase Emulator tests

- Firestore and Storage owner/role/anonymous matrix in `SECURITY.md`.
- Malformed report schema, denied cross-user document and image access, invalid paths and limits.
- Sync conflicts, moderation audit and notification recipient conditions.
- Never point test writes at project `accesspak`.

### Manual accessibility and responsive review

- Web: keyboard-only, NVDA or equivalent screen reader, 320 px width, desktop, 200% text, visible focus and contrast.
- Android: TalkBack, font scaling, touch targets, permission denial, offline transition and upload.
- Urdu RTL: search, mixed-script names, form errors, map/list controls, detail pages and navigation.
- Include wheelchair users, blind/low-vision users, Deaf/hard-of-hearing users and neurodivergent participants in formative evaluation; document consent and avoid claiming certification.

## Milestone commands

```powershell
dart format <changed-files>
flutter analyze
flutter test
flutter build web
# Start Firebase emulators explicitly for rules/function suites.
```

Record exact exit code, runtime, scope and device/browser. For failures, preserve logs and open a follow-up issue/roadmap entry. A build alone does not verify runtime or accessibility.
