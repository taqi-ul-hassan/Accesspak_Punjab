# AccessPak release readiness

The current app is a local-first prototype. Its place directory, reports, review decisions, and settings remain on one device. The Firebase project configuration is retained as groundwork, but this version does not initialize Firebase or synchronize reports.

Before enabling cloud data or publishing a public release:

1. Design and implement AccessPak-specific typed Firestore repositories and report ownership rules.
2. Test Firestore and Storage rules with the Emulator Suite; current report and attachment access is denied.
3. Decide whether public discovery, anonymous contribution, or account-based contribution best fits the threat model; do not reintroduce student/course authentication.
4. Implement consent, evidence retention, correction, account/data deletion, and privacy contact details.
5. Conduct documented on-site assessments before labeling venue observations verified.
6. Set a project-owned Android application ID and signing configuration.
7. Pass formatting, Flutter analysis, tests, web/mobile builds, responsive checks, and assistive-technology review.
8. Test offline caching, report submission, moderation, recovery, image handling, and backup/restore on supported devices.

Do not deploy rules, storage, or data migration until emulator validation and explicit project approval.
