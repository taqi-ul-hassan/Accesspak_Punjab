# Test results

## 2026-12-16 map discovery milestone

- `flutter analyze --no-pub` passed with no issues.
- `flutter test --no-pub --reporter compact` passed all seven widget tests. The new map test checked that venue text filtering reduced the result strip to one card and left one matching marker.
- `flutter build web --no-pub --no-wasm-dry-run` produced `build/web` successfully. Flutter reported a Cupertino font tree-shaking notice.
- Browser inspection could not be completed because the browser automation runtime failed to initialize. Android debug build and Firebase Emulator Suite were not run for this milestone.
- `flutter doctor -v` found a healthy Flutter, Android, Chrome, and network toolchain. Windows desktop development lacks Visual Studio, which does not block the Android and web targets.

Tests do not yet cover map tile failures, GPS permission handling, marker clustering, native screen readers or cloud roles.
