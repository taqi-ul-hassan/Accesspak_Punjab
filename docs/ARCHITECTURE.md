# Architecture specification

## Current state (audited)

- Flutter startup is in `lib/main.dart`. The app shell, route push helper and Material 3 theme are in `lib/app/`. StatefulWidget handles transient form and navigation state. Hive listenables drive persisted state.
- Feature screens are grouped under `lib/features/`. Screen files currently share a Dart library through part directives so existing callers and route constructors keep working. The directory repository, observation model, checklist definitions, navigation helper and theme are separate libraries.
- The Hive directory adapter opens the existing snapshot and projects scenario facts as unknown while retaining their original scenario status. Backup normalization applies the same transformation. Observation/report details still use legacy maps in several UI paths.
- Student auth and University/academic code added for Assignments 3 and 4 were removed from active app source and archived under `archive/assignments_3_4/`.
- Place and report data commonly travel as `Map<String, dynamic>`. Hive stores local snapshots. Firebase groundwork/configuration remains, but no Firebase login, directory sync, report cloud repository, messaging, or storage upload is active.
- `assets/accesspak_places_seed_v3.json` bundles 90 entries. Seed merge is performed at app start and interacts with existing local facility facts.

## Target feature boundaries

```text
app bootstrap and routing
  ├── auth and account
  ├── directory: domain / repository / application / presentation
  ├── search and map
  ├── reports and moderation
  ├── accessibility profile and recommendations
  ├── notifications
  └── shared design system, localization, telemetry, platform services

directory domain ← repository interface ← local Hive cache
                                     └── Firestore remote data source
reports domain   ← repository interface ← local outbox/cache
                                     └── Firestore + Storage data sources
```

Presentation code should depend on application services/use cases and repository abstractions, not raw Hive boxes or Firestore collections. Keep the current Hive behavior as an adapter during migration. Keep future accessibility models independent from archived student/course schemas.

## Migration principles

1. Introduce immutable typed models and explicit `fromJson`/`toJson` validation.
2. Add schema versions and migration fixtures before changing Hive serialization.
3. Define repository contracts, then adapt current local operations without changing visible behavior.
4. Add remote synchronization as an optional data source behind those contracts.
5. Migrate one screen/workflow at a time, retaining old routes until parity is demonstrated.
6. Remove compatibility paths only after migration, backup/restore, and regression tests pass.

## Data consistency

Use stable venue IDs and facility IDs. Treat each facility observation as an appendable evidence-backed record with a derived current state. Preserve `observedAt`, `submittedAt`, `reviewedAt`, `reviewerId`, source reference, evidence attachment metadata, and correction/supersession link. Never equate image presence with verification. Keep user-submitted, pending, approved, rejected, stale, and scenario records distinguishable. Define deterministic merge/conflict rules before cloud sync.

## Firebase boundaries

- Public place reads are allowed. Place writes remain administrator-claim-only in the rules.
- Firestore rules enforce all document access. Client checks only hide unavailable controls.
- Report cloud access is denied until an AccessPak-specific cloud workflow is implemented and emulator-tested.
- Storage paths must bind uploads to report owner and allowed report state, enforce safe MIME/size limits, and restrict reads to intended audiences.
- Local emulator configuration and non-production identities are required for rules and synchronization tests.
- No production deployment is implied by this specification.
