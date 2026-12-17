# Quality and security verification strategy

## Test layers

- **Unit:** typed model validation, JSON compatibility, checklist applicability, score/confidence calculations, merge/conflict policy, validators, migration logic.
- **Widget:** Explore/search/filter, place details/status labels, report forms, moderation actions, empty/error/offline states, accessibility semantics, localization/RTL.
- **Integration:** sign-in and verification flows with emulator identities; local cache restart/offline behavior; report create/review/status transitions; backup and restore.
- **Rules:** Firestore and Storage Emulator Suite for anonymous, owner, other user, moderator, admin, malformed request, oversized media, and path mismatch cases.
- **Web/device:** build and smoke-run all primary workflows at mobile/tablet/desktop sizes; keyboard, screen reader, image upload, map and notification permission behavior.
- **Performance:** startup, large lists, map markers, images, search, memory, and network/cache metrics on a recorded target device.

## Baseline findings (repository inspection)

- `test/widget_test.dart` contains intended widget and backup coverage, but static analysis currently fails because `seeds` is undefined at lines 29, 108, and 120. Tests cannot be considered runnable until this is fixed.
- Firestore Emulator rules test sources and Node dependencies exist under `firestore-tests/`; their current pass status has not been rerun in this audit.
- `firestore.rules` now contains AccessPak place rules and denies cloud report access until an AccessPak-specific workflow exists.
- `storage.rules` denies access until report ownership and moderation are enforced end to end.
- App initializes Firebase directly; no Dart-side emulator wiring was identified in this inspection. Verify exact initialization before adding emulator switches.
- Firebase project config references `accesspak`; do not run write tests against it.
- The repository root did not appear to be a Git worktree at audit time, so Git-based checkpoints could not be created.

## Commands for each implementation milestone

```powershell
dart format <changed Dart files>
flutter analyze
flutter test
# Run focused Firestore/Storage rules tests only against a configured emulator.
flutter build web
```

Add platform integration and performance commands when those suites are established. Report exact command, exit status, and scope. Do not convert a timed-out or partial suite into a pass claim.

## Security review checklist

- Validate all client fields and enforce strict field allowlists in rules/server code.
- Deny cross-user report and image reads/writes; bind media to immutable report ownership.
- Test claims and role revocation/refresh behavior. Never assign claims from client code.
- Review App Check, abuse limits, pagination, data retention, backup/privacy, image metadata, and consent before wider deployment.
- Check packages and generated assets; do not commit service account credentials or private keys.
- Test with Firebase emulators and synthetic identities only. No live data mutation or deployment in this roadmap task.
