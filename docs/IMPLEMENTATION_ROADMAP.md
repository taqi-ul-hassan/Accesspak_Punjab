# Revised implementation roadmap

Roadmap after competitive research, ordered by dependency and risk. Time estimates are student-project person-weeks and should be replanned after the first milestone.

## Phase 0 — stabilize baseline (1–2 weeks)

**Scope:** fix analyzer failures (`seeds` undefined in widget tests), identify source/build causing blank browser viewport, establish runnable focused tests, determine whether/how to establish Git history, document supported Flutter/Firebase toolchain.

**Acceptance:** clean `flutter analyze`; focused `flutter test` passes; web build and browser smoke render Explore; repo checkpoint strategy recorded. No feature work is declared until actual runtime is observed.

## Phase 1 — security and evidence trust (2–4 weeks)

**Scope:** Firestore/Storage Emulator configuration; strict report schema validation; bind Storage reads/writes to report owner/state; limit attachment count/size/type and safe paths; rules tests; label/exclude scenario evidence; audit report approval and corrections.

**Acceptance:** emulator tests pass for anonymous, owner, unrelated user, reviewer, admin and malformed requests; another user cannot access owner-private evidence; scenario observations do not count as verified or influence recommendations; rules remain undeployed.

## Phase 2 — typed domain and local migrations (3–5 weeks)

**Scope:** immutable place, sublocation, facility profile, observation, evidence, report and profile models; JSON validators; versioned Hive schema; migration and backup fixtures; stable IDs and localization keys.

**Acceptance:** legacy v3 seed + current Hive snapshot migrate losslessly in fixtures; invalid input rejected with actionable errors; backups restore prior supported schema; unit tests cover status/applicability/evidence cases.

## Phase 3 — repositories and modular structure (3–5 weeks)

**Scope:** repository interfaces, Hive adapters, feature application services; separate directory, reports, moderation, map/search and shared UI; consistent navigation/state strategy selected with an ADR.

**Acceptance:** Explore/details/reports preserve functionality; views do not open raw Hive boxes or Firestore directly; integration tests pass against local adapter; import cycles and oversized entry modules reduced.

## Phase 4 — secure cloud sync and field mode (4–7 weeks)

**Scope:** Firestore repository, cache/outbox, connectivity/retry states, conflict resolution, paginated queries/indexes, media upload queue and cleanup; emulator-backed end-to-end sync.

**Acceptance:** create/read/update flows work online/offline; conflict visible and resolvable; no silent clobber; app restart recovers pending writes; emulator verifies auth/rules; zero production mutations.

## Phase 5 — professional discovery and personalization (3–6 weeks)

**Scope:** refine Sociability-inspired map/list search UX in original AccessPak design; optional profiles; venue check filters; unknown/freshness signals; map/list parity and low-bandwidth behavior.

**Acceptance:** tested phone/tablet/web breakpoints; screen-reader/keyboard flows; profile matching explanation and unknown handling; Urdu RTL test passes; tasks co-tested with disabled participants.

## Phase 6 — assessment, moderation and partners (4–8 weeks)

**Scope:** trained assessment templates; AccessAble-style measurable route audit; quick contribution plus detailed review; reviewer/venue partner console; changes, disputes and scheduled rechecks; Mapathon planning.

**Acceptance:** 2 pilot venue profiles audited with stakeholders; traceable observation version history; review queue and partner submission rules tested; campaign/coverage dashboard uses qualified evidence counts.

## Phase 7 — recommendations and optional innovation (3–8 weeks)

**Scope:** explainable profile matching, freshness/coverage analytics, venue status notifications, optional voice-assisted search/contribution; AI only for non-authoritative suggestions if user/privacy research supports it.

**Acceptance:** evaluate false positives and unknowns; voice has equivalent touch/keyboard pathway; AI output is visibly a suggestion and human-confirmed; opt-in privacy/performance review documented.

## Phase 8 — release readiness (2–4 weeks)

**Scope:** full automated suites, manual assistive-tech review, dependency/security checks, performance profiling, recovery/retention/export docs, deployment/rollback runbook.

**Acceptance:** Flutter analyze/tests/build; emulator rules and function tests; documented browser/device matrix; accessibility review with issues resolved or disclosed; release checklist passed. Any production deployment or billing change requires separate approval.

## Engineering checkpoints

At each phase: create a scoped design note, implement the smallest vertical slice, format, analyze, test, inspect the app, review authorization/privacy, update `PROGRESS.md`, and create a Git checkpoint when the repository has a safe, established Git history. Do not claim unchecked roadmap items are complete.

## Immediate next actions

1. Fix tests to use the production-seed accessor or fixture and make suite initialization deterministic.
2. Inspect Flutter/browser logs for the blank runtime and rebuild/verify current source.
3. Run existing Firestore emulator tests and inspect their coverage; add Storage emulator cases.
4. Address report image authorization and report schema in isolated emulator-tested changes.
5. Start typed data models with compatibility fixtures before moving UI/state.
