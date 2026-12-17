# Revised product requirements

## Product definition

AccessPak Punjab helps residents and visitors explore place-specific accessibility information, understand its evidence and freshness, find facilities relevant to their needs, and contribute corrections. It informs decisions; it does not certify legal/building-code compliance or guarantee that a journey is accessible.

## Users and needs

- **Visitor:** search and compare venues without account friction; choose needs; see unknowns, route details, date and source; use map or accessible list.
- **Contributor:** report one observation quickly or complete a structured assessment; save draft; understand photo/privacy rules; track review state.
- **Reviewer:** compare submissions with evidence policy; request clarification; approve/reject with reason; preserve history and conflicts.
- **Venue contact:** submit an official statement and respond to corrections without self-certifying as independently verified.
- **Field mapper/partner:** conduct a repeatable multi-facility/route survey offline, then sync safely.
- **Administrator/researcher:** manage categories, checklist versions, imports, campaigns and aggregate coverage while respecting access controls.

## Functional requirements

### Discovery

1. Search venue, city, address, landmark and aliases; support English, Urdu and useful Roman Urdu transliterations.
2. Show map and equivalent list; preserve list access when tiles/location are unavailable.
3. Filter against venue-applicable profile needs; explain match, unknown and excluded criteria.
4. Paginate results and show last-updated/evidence summary without implying certainty from a completeness percentage.
5. Browse publicly without creating an account where allowed by the threat model.

### Place and facility detail

1. Model place, sublocation, route segment, facility definition, observation, evidence attachment and review as typed entities.
2. Use venue profiles with versioned, localized and conditionally applicable checklists.
3. Represent available/unavailable/unknown/not applicable distinctly.
4. Show evidence class, source, observation date, measurement and reviewer state beside each fact.
5. Keep scenario content separated and excluded from verified counts, recommendations and public exports.
6. Provide venue identity photos separately from facility-evidence media with alt text and rights/source metadata.

### Profiles and matching

1. Allow optional user-selected needs, preferred accommodations and avoidances; do not solicit diagnoses.
2. Support session-only profile without sign-in and explicit save/delete control for persisted preferences.
3. Match only relevant checks and show missing/old/conflicting evidence as caveats.
4. Do not declare a location accessible based on a weighted score unless the methodology is validated with users and failures are safely represented.

### Reporting and moderation

1. Submit a facility observation with place, sublocation, facility, status, date, source, notes, and optional consented evidence media.
2. Save drafts and queue submissions offline with visible pending sync/review status.
3. Validate field allowlists, ownership, max lengths, MIME/signature, image size and attachment count.
4. Enforce moderation and role checks server-side; preserve audit history and prior records.
5. Allow corrections, dispute handling, expiry/recheck and user notification.

### Platform and operations

1. Provide Hive/local cached directory with an explicit Firestore sync/outbox design and conflict resolution.
2. Define Firestore collections, indexes, storage paths, authorization, retention and emulator fixtures.
3. Provide partner/admin dashboard for queue aging, overdue observations, geographic coverage, profile/checklist versions, and aggregate gaps.
4. Offer optional notifications for a user's report status or selected venue changes; default to minimal lock-screen information.
5. Provide data export and account/profile deletion routes consistent with retention rules.

### Accessibility and localization

1. Meet WCAG 2.2 AA for web as a target and native platform accessibility practices, validated manually with disabled participants.
2. Support semantics, keyboard/focus, TalkBack/VoiceOver, scalable text, contrast, captions/alt text, reduced motion, errors and equivalent map list.
3. Localize copy, validation, date/number formats and checklist concepts; validate Urdu RTL on all primary workflows.
4. Respect permission choice for location, camera, notifications and voice; provide a meaningful alternative for each denied permission.

## Non-functional targets (proposed)

- Cold start to interactive view under 3 seconds on representative mid-range Android test hardware, measured after baseline.
- Search response under 500 ms for cached directory results at 90-place baseline; use pagination/indexing for growth.
- Offline cached browse and draft entry work without network; sync state is understandable and recoverable.
- No facility observation is lost on application restart; backup/restore compatibility is tested across schema versions.
- Firestore/Storage default-deny policy with emulator-tested owner/role matrix.
- WCAG 2.2 AA evaluation, 200% text zoom, 320 px web width, standard phone/tablet/desktop breakpoints.
- Error, retry, stale-data, conflicting evidence and unsupported permission states have designed UI paths.

## Out of scope until validated

- Legal certification or code compliance judgments.
- AI inference that labels a venue accessible from photos.
- Turn-by-turn accessible navigation until sidewalk, curb, transit and route-obstacle data is sufficiently complete.
- Public cloud deployment, paid billing upgrade, broad sharing of exact user location, or production migration without explicit project approval.

## MVP acceptance gate

The next implementation milestone should deliver: repairable analyzer/test baseline; emulator-tested Storage/report ownership; typed Place/FacilityObservation/Report models and schema migration tests; existing Explore/detail/report behavior preserved; scenario data excluded from verified outputs; a responsive keyboard/semantics smoke test; and an updated build/test record.
