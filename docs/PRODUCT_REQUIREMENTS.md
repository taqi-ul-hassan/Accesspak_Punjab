# AccessPak Punjab 2.0 product requirements

This is the canonical requirements document. It elaborates the competitive analysis and is consistent with `REVISED_PRODUCT_REQUIREMENTS.md`; neither document implies that planned items have shipped.

## Product promise

Help people in Punjab plan visits using facility-level accessibility facts, transparent evidence and user-selected needs. AccessPak informs individual decisions; it must never imply that one global score certifies a venue or guarantees a successful journey.

## Priority journeys

1. Discover a nearby venue from list or map without an account.
2. Choose a reusable or one-time access profile; see relevant facility matches, unknowns, conflicting evidence and recency.
3. Open venue details organized by travel, approach, entrance, route, service and amenities; view measurable facts and correctly attributed imagery.
4. Submit a one-fact update or structured visit report, save offline, and track pending/reviewed/rejected status.
5. Review evidence by role; approve, request clarification, reject, correct, or supersede while retaining an audit trail.
6. Run a structured partner or community mapping campaign and monitor geographic coverage and evidence freshness.

## Requirements

- **Trust:** every facility claim includes evidence class and date; venue identity data and accessibility evidence remain separate; scenarios never count as verified or feed recommendations.
- **Personalization:** preferences are optional and expressed as facilities/accommodations, not diagnoses; unknown/unmet essential requirements are visible and cannot be hidden by an aggregate score.
- **Contribution:** quick and detailed paths, drafts, offline queue, photo consent/privacy prompts, input validation and report tracking.
- **Local fit:** English/Urdu/RTL, Roman Urdu-friendly search, locally meaningful venue profiles, low bandwidth and variable connectivity, locally relevant partner roles.
- **Accessibility:** WCAG 2.2 AA evaluation target for web and equivalent Flutter native accessibility practices; keyboard, semantics, scalable text, contrast, focus, RTL and disabled-user evaluation.
- **Platform:** modular Flutter features, typed data, repository boundaries, local cache, secure Firebase integration, emulator-tested authorization, observable sync errors and pagination.
- **Administration:** role-limited evidence queue, history, data-quality/freshness analytics, exports and campaign/venue management.
- **Privacy/security:** minimum personal data, owner-bound reports/media, least privilege, clear retention/deletion and permission rationale.

## Out of scope for initial transformation

Legal accessibility certification, autonomous AI accessibility verdicts, production migration/deployment, billing changes and citywide turn-by-turn accessible navigation without reliable route data.

## Product acceptance gates

See `IMPLEMENTATION_ROADMAP.md` and `TEST_PLAN.md`. A requirement is complete only with interface, domain behavior, authorization, error/empty/offline behavior, accessibility checks, automated tests, actual runtime inspection, and progress evidence. No roadmap status can be inferred from this requirements document.
