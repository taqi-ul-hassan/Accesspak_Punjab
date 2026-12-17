# AccessPak transformation plan

## Baseline and acceptance gates

| Workstream | Existing behavior | Gap, dependency and completion check |
|---|---|---|
| Local architecture | Hive snapshot, backup import/export, Material 3, Navigator and widget state | Separate storage, domain, routes, theme and feature screens. Open existing snapshots, submit and approve a report, navigate back, and restore a backup against real fixture IDs. |
| Firebase | Client configuration and restrictive rules | Implement AccessPak identities, private profiles, scoped roles, immutable assessment history and private uploads. Require emulator allow/deny tests for each actor before enabling cloud writes. |
| Discovery | Directory search, category/facility filters, map pins and bookmarks | Share one query and selected venue between map/list, then add clusters, GPS permission fallback, autocomplete and city scope. Compare IDs across both views. |
| Venue evidence | 90 venues across 22 cities; 774 bundled facility records | Source text identifies 709 owner-attributed observations, 54 unknowns and 14 scenarios. These counts describe dataset labels. Keep scenarios out of results and distinguish venue photos, reference photos and report evidence. |
| Contributions | Device-local submissions, reviews, photos and backup | Build autosaved drafts, offline outbox, stable submission IDs, retry and corrections after backend rules. Verify interrupted and repeated sends preserve history. |
| Personal and business | Local language, theme and text settings | Add account preferences, mapping activity, notifications, evidence-backed business claims and listing revisions. Only approved owners may propose changes. |
| Administration | Local review queue accessible to device user | Gate cloud administration by server-issued roles. Test claim review, audit history, account management and analytics with denied ordinary users. |
| Release | Flutter web smoke check and existing widget suite | Test Urdu/RTL, native screen reader, text scaling, Android release build and full emulator integration. Document measured results. |

## Screen delivery sequence

1. Establish local regression coverage and isolate the existing features. Recover the starting source from the sibling AccessPak_Punjab_repo_bundle.zip.
2. Implement account entry, registration, sign-in, verification, reset, consent and session/profile setup.
3. Deliver map discovery, list results, search suggestions, nearby, city picker, categories, accessibility filters, preview and saved places.
4. Deliver venue overview, location, entrances, circulation, toilets, parking, transport, sensory information, media, sources and assessment history.
5. Deliver add venue, pin placement, survey selection, facility observations, measurements, evidence capture, drafts, submission review, tracking and corrections.
6. Deliver profile, preferences, community activity, mapping campaigns, achievements, notification inbox, business claims, claim tracking, listing editor and revisions.
7. Deliver protected overview, users, venues, review queue, report detail, verification, disputes, business approvals, audit log and analytics. Complete the device, accessibility and recovery checks before release.

Use the existing local flows until their replacements pass the same tasks. A screen reaches acceptance when its primary action persists or retrieves the intended data and handles failure, empty and permission states relevant to that action.
## Findings that affect the next implementation

- The restored snapshot and the active directory both use the scenario-aware projection. The seed itself remains available for reproducible imports. Previously overwritten device evidence can only be recovered from a prior backup or report history.
- Shared publication needs different authority from the local review centre. A device user can currently make a local decision. An authenticated app must submit a review request and receive a decision enforced by the server.
- Current seed reconciliation also falls back to normalized venue names. Duplicate names in different cities need explicit ID aliases before a bulk geographic import.
- Place details and report submissions carry string-valued maps through several screens. Start the next migration with the report submission and moderation pair, because both update the same persisted snapshot. Keep serialization fixtures for dates, photos and legacy profile keys.
- Urdu strings are hand-selected in widgets, and the application text-size setting overrides the system scaler. Screen-reader, text scaling and translation checks are still required for the audited UI.
- Android release signing currently references the debug signing configuration. The debug artifact is suitable for development installation. Set up owner-controlled release signing before distribution.
