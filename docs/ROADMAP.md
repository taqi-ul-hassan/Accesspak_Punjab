# AccessPak Punjab engineering roadmap

## Goal

Evolve the existing academic project into a maintainable, secure, accessible, evidence-aware platform while preserving working behavior. Complete one measurable milestone at a time; do not treat roadmap items as implemented until verified.

## Workstreams and acceptance criteria

| ID | Workstream | Acceptance criteria | Dependencies |
| --- | --- | --- | --- |
| A | Baseline and engineering controls | Architecture, data, security, and test baselines recorded; app flows inventoried; no undocumented production writes | None |
| B | Typed domain and modular boundaries | Place, facility observation, report, profile, evidence, and venue profile have validated typed models; JSON/Hive adapters preserve old records; migrations are versioned and tested | A |
| C | Repository and offline sync | Directory/report UI depends on repository interfaces; local cache remains usable offline; Firestore sync has retry, conflict, pagination, and stale-data behavior; emulator tests pass | B, security design |
| D | Authentication and authorization | User/staff/admin roles come from trusted claims; rules enforce least privilege; Storage object ownership and report linkage validated; unauthorized cases tested in emulator | A |
| E | Evidence, scoring, and recommendations | Each facility state has source, observation date, reviewer state, and confidence; scenarios never enter public/verified counts; scoring explains missing and stale data; recommendations respect venue profile and user needs | B, C, D |
| F | Search, maps, and venue management | Search/filter queries are paginated and indexed; map handles location errors and large result sets; imports validate schema and preserve evidence provenance | B, C |
| G | Reporting and moderation | Reports are owner-bound, rate-limited, size/type validated, reviewable, auditable, and correctly reflected in status history; correction path documented | C, D |
| H | UI system and application accessibility | Responsive layouts on phone/tablet/web; reusable tokens/components; keyboard, semantic labels, focus, screen reader, contrast, large text and Urdu RTL checks pass | A |
| I | Personalization and voice | Optional accessibility preferences are private and editable; recommendations use preferences locally or with consent; voice flows have accessible alternatives and permission rationale | B, H |
| J | Notifications and analytics | User-controlled notifications link to report status; analytics are privacy-minimizing, consent-aware, and never expose sensitive report content | C, D, G |
| K | Quality, performance, and release | Unit/widget/integration/rules tests; web/mobile builds; accessibility and responsive checks; dependency review; release checklist and rollback instructions complete | All relevant workstreams |

## Suggested milestone order

1. Audit and write the baseline (A, this roadmap, architecture, schema, design and QA documents).
2. Fix security-critical report and Storage boundaries in emulator-tested changes (D, G).
3. Add typed models, serialization contracts, migration tests, and repository interfaces while keeping Hive data working (B).
4. Split directory screens and services into feature modules; standardize state and routing only where it improves clear boundaries (B, H).
5. Add Firestore-backed directory sync behind repository interfaces; validate offline, conflict, retry, and pagination behavior in an emulator (C, F).
6. Establish evidence lifecycle and accessible search/recommendations (E, F, H).
7. Add personalization, report tracking notifications, analytics, and voice support with privacy review (I, J).
8. Run full release validation and document outstanding risks (K).

## Cross-cutting gates

- **Evidence gate:** scenario data, unverified observations, approved observations, and corrections are distinct in storage and UI. Scenario data cannot contribute to verification claims or confidence scores.
- **Security gate:** rules tests cover owner, reviewer, administrator, anonymous, malformed, and cross-user cases. Storage authorization is tied to the corresponding report.
- **Offline gate:** display cached data with its last-updated time and clearly represent pending writes; do not silently overwrite conflicting observations.
- **Accessibility gate:** test semantics and keyboard operation at each responsive size, in English and Urdu RTL, at enlarged text.
- **Release gate:** no production deploy, billing change, or data migration without a reviewed plan and explicit authorization.
