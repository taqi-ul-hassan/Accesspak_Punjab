# Database schema and migration plan

See `DATA_SCHEMA.md` for full field definitions. This file is the requested canonical schema entry point. Current implementation is a Hive snapshot with dynamic maps for the directory and reports; the proposed centralized directory schema below is not deployed.

## Proposed Firestore collections

- `places/{placeId}` — stable venue identity, category, locality, optional GeoPoint, sources, photo metadata, active checklist profile/version, publication state and timestamps.
- `places/{placeId}/observations/{observationId}` — append-only facility or route observation, value/unit, status, evidence class, source, observer, time, moderation state, reviewer and supersession/correction references.
- `venueProfiles/{profileId}/versions/{versionId}` — localized checklist definitions and applicability rules. Keep historic versions immutable.
- `reports/{reportId}` — owner-bound community submission, proposed observation, attachments, review state/reason and audit timestamps.
- `users/{uid}/profile/accessibility` — opt-in facility preferences and locale, owner-only.
- `mapCampaigns/{campaignId}` — partner-managed geographic assignment, time window, checklist version and participation rules.
- `auditEvents/{eventId}` — append-only trusted administrative/moderation action records with actor, target, reason and time.
- `userDevices/{uid}/tokens/{tokenId}` — existing notification token path, owner-protected.

## Storage

Use a generated attachment ID and report-owned path; store only metadata/reference in Firestore. Rules should establish that the authenticated UID owns the pending report, enforce allowed file type/size/count, restrict reads to the owner and authorized review/publication audience, and prevent path substitution. Define cleanup for rejected/deleted reports and image metadata privacy.

## Core enums and fields

- Facility status: `available`, `unavailable`, `needsVerification`, `notApplicable`.
- Evidence class: `scenario`, `venueStatement`, `officialDocument`, `communityObservation`, `trainedAssessment`, `thirdPartyImport`.
- Review state: `pending`, `approved`, `rejected`, `stale`, `superseded`, `notRequired`.
- Every object has `schemaVersion`; dates are timestamps with explicit observed/submitted/reviewed meaning.

Scenario evidence is isolated from verified/current-observation metrics and public trust claims. Never overwrite observation history to update the current projection.

## Offline cache and sync

Keep Hive as validated local cache during transition. Maintain an outbox with stable mutation IDs, retry/backoff state, and per-write result. Sync is idempotent; conflict is explicit and surfaced for moderation rather than last-write-wins. Cache last synced time, support paginated incremental reads, and define attachment upload resumption. Validate all behavior on Firebase emulators before any production rollout.

## Migration sequence

1. Define typed models/JSON codecs and fixtures for bundled seed, Hive snapshot and backup formats.
2. Add `schemaVersion`; implement reversible-to-backup, repeatable local migrations.
3. Add repository interfaces and preserve Hive behavior.
4. Implement Firestore adapters and emulator fixtures separately from the live `accesspak` project.
5. Dual-read/compare in emulator only, define backfill and rollback strategy, then request approval before production migration.
