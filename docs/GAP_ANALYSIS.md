# Gap analysis

| Area | Current implementation | Required work | Acceptance gate |
| --- | --- | --- | --- |
| Discovery | Map landing, local search/city/facility filters, markers, results strip and list tab | Share a query controller across map and list, cluster markers, bound searches, location permission and nearby | Both views show matching venue IDs after every filter; map remains usable without tiles or GPS |
| Venue evidence | Category checklists and source/date/photo fields | Measurements, independent evidence kinds, history and correction flow | Scenario facts are unknown; approved observation remains traceable |
| Identity | Guest directory | Firebase Auth and role-backed profiles | Emulator verifies guest, owner, reviewer and admin access |
| Contributions | Local reports and review | Drafts, evidence upload, sync, tracking and server moderation | Offline retry preserves a single report and immutable history |
| Business and admin | Local review queue accessible on device | Claims, verified owner control, admin operations and audit logs | Rules deny ordinary users all privileged writes |
| Language and accessibility | Partial Urdu, RTL toggle, local text scale | Structured localization, system text scale, semantics and device review | Keyboard, TalkBack, 200% text and Urdu tasks pass |
| Engineering | Feature folders but raw map records and direct Hive use | Typed models, repositories, app state and named navigation | Legacy snapshots and backups migrate losslessly |

The complete screen-by-screen state is recorded in `IMPLEMENTATION_STATUS.md`.
