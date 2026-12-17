# Proposed accessibility data schema

This is a target schema, not a description of every existing field or a deployed database. Keep a compatibility adapter for current seed JSON and Hive snapshots.

## `places/{placeId}`

| Field | Type | Meaning |
| --- | --- | --- |
| `schemaVersion` | integer | Document contract version |
| `name`, `categoryId` | string | Display name and venue profile key |
| `address`, `cityId` | string | Searchable locality fields |
| `location` | GeoPoint | Optional validated coordinate |
| `sourceRefs` | array | Provenance for identity/address/coordinate facts |
| `photoRefs` | array | Venue photos with URL/path, rights/source, and alt text |
| `checklistProfileId` | string | Versioned venue-specific checklist |
| `createdAt`, `updatedAt` | timestamp | Audit times |
| `published` | boolean | Directory visibility |

## `places/{placeId}/facilityObservations/{observationId}`

| Field | Type | Meaning |
| --- | --- | --- |
| `facilityId` | string | Stable checklist item identifier |
| `status` | enum | `available`, `unavailable`, `needsVerification`, `notApplicable` |
| `evidenceKind` | enum | `scenario`, `ownerObservation`, `communityReport`, `officialSource`, `reviewedEvidence` |
| `sourceRef` | string/null | Source URL/reference or report ID |
| `notes` | string | Bounded plain text; no personal data |
| `attachmentRefs` | array | Evidence attachment IDs, never arbitrary user paths |
| `observedAt`, `submittedAt` | timestamp | Observation and submission time |
| `submittedBy` | UID/null | User who submitted the observation |
| `reviewState` | enum | `notRequired`, `pending`, `approved`, `rejected`, `superseded` |
| `reviewedAt`, `reviewedBy`, `reviewReason` | optional | Moderation audit information |
| `supersedesId` | optional string | Prior observation this record replaces |
| `schemaVersion` | integer | Contract version |

Scenario observations must be tagged `evidenceKind=scenario`, excluded from verified counts, public claims, and evidence confidence. The current UI may surface a scenario for private demonstration but must not describe it as on-site verified.

## `reports/{reportId}`

Fields: `placeId`, `facilityId`, `proposedStatus`, `notes`, `sourceRef`, `observedAt`, `submittedAt`, `uid`, `state`, `attachmentRefs`, `reviewerUid`, `reviewedAt`, `reviewReason`, `schemaVersion`. Require a strict allowlist, bounded strings/arrays, valid enum values, owner UID equality on create, and immutable ownership after creation.

## `users/{uid}/accessibilityProfile`

Optional user-controlled needs and preferences: `requiredFacilityIds`, `avoidFacilityIds`, `mobilityProfile` as explicit opt-in categories, `language`, `updatedAt`, `schemaVersion`. Collect only what powers a requested feature. Enforce owner-only access and provide export/delete controls. Do not use medical diagnoses.

## Venue profiles and checklist versions

`venueProfiles/{profileId}` stores category, display label, active checklist version, and versioned `facilityDefinitions`. Each definition has stable ID, label localization keys, guidance, applicability rules, and evidence requirements. An old observation keeps its original checklist version so later checklist edits do not change historical meaning.

## Local cache

Hive cache records mirror validated domain objects, track `schemaVersion`, `lastSyncedAt`, and pending mutation IDs. Migrations must be repeatable and covered by old-version fixtures. Backups validate version and size before restore.
