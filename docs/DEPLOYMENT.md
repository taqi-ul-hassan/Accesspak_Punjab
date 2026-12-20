# Web deployment

## Target and scope

The configured Firebase Hosting site is `accesspak` in project `accesspak` (`https://accesspak.web.app`). The web release is built with the default **local-only** mode. Venue seeds are bundled, and saved places, reports, reviews, and preferences remain in the visitor's browser storage. The release does not activate Firestore accounts, shared moderation, or synchronized community data. Reference photographs and directory listings do not verify facilities.

The map currently uses standard OpenStreetMap raster tiles. It requests only the visible interactive map and displays attribution in a top control as well as the map widget. Review the [OpenStreetMap tile usage policy](https://operations.osmfoundation.org/policies/tiles/) before scaling traffic or adding offline maps; this service provides no availability guarantee.

Do not include `ACCESSPAK_CLOUD_MODE=configured` in a public build until the end-to-end cloud workflow, authorization, and evidence publication are tested against an isolated project. Hosting deployment alone does not deploy Firestore or Storage rules or write venue data.

## Release procedure

From the project root:

1. `flutter pub get`
2. `dart format --output=none --set-exit-if-changed lib test`
3. `flutter analyze --no-pub`
4. `flutter test --no-pub --concurrency=1`
5. `flutter build web --no-pub --no-wasm-dry-run`
6. `firebase emulators:start --only hosting --project demo-accesspak-tests` and check `/` plus a deep link such as `/venue/unknown` locally.
7. `firebase deploy --only hosting --project accesspak`
8. Check the live root and deep-link HTTP responses, launch the UI in a browser, and record the release ID and limitations in `PROGRESS.md`.

## Rollback

Use Firebase Hosting release history to roll back to the preceding release if startup or navigation fails. The source commit and Firebase deployment output must be recorded together. Restoring a Hosting release does not restore visitor browser storage or modify Firestore/Storage.

## Open release gates

Full English and Urdu coverage, RTL and assistive technology review, Android device validation, shared cloud data, and moderated evidence publication are not complete. Do not describe the local-only web release as the finished platform.
