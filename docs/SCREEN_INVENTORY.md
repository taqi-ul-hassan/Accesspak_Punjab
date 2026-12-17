# Screen inventory and audit status

The complete 60-screen status matrix is in [IMPLEMENTATION_STATUS.md](IMPLEMENTATION_STATUS.md).

## Current verified screen/workflow inventory

Based on current repository navigation and source inspection. Assignment 3 and 4 student/academic screens are archived and are not part of the active app.

| Screen/flow | Current evidence in repo | Current gaps / validation |
| --- | --- | --- |
| Explore/search/category filters | `lib/features/discovery/discovery_screen.dart` | Implemented; local release web smoke check loads the 90-place directory; search, narrow widths and large text need broader checks |
| Venue detail/checklist/photos | `lib/features/venues/venues_screen.dart` | Implemented in source; evidence class and scenarios need trustworthy UI distinction |
| Map | `lib/features/map/map_screen.dart` | Implemented; visual, screen reader, no-tile/no-location and large result tests pending |
| Saved venues | `lib/features/saved/saved_screen.dart` | Source feature; persistence and screen-reader review pending |
| Add venue | `lib/features/venues/add_place.dart` | Source feature; validation, duplicate prevention and ownership review pending |
| Submit report/photo | `lib/features/reports/reports_screen.dart` | Source feature; storage authorization gap and end-to-end upload/retry tests |
| Report list/history | `lib/features/reports/review_screen.dart` | Source feature; report tracking and sync state need validation |
| Reviewer queue/details | `lib/features/reports/review_screen.dart` | Local moderation workflow exists; reviewer authorization and audit persistence need tests |
| Settings/theme/text size/language | `lib/features/settings/settings.dart` | English/Urdu and RTL exist; full RTL and system text scale validation pending |
| Accessibility guide/privacy | `lib/features/settings/help.dart` | Present; privacy contact details are placeholder and guidance review pending |
| Backup/restore | `lib/features/backup/backup_screen.dart` | Source feature; dedicated restore flow test still needed |
| Cloud notifications | Archived in `archive/assignments_3_4/assignment_4/` | Assignment 4 student notification functions removed from the active app |

## Planned screens and states

Onboarding/access profile, recommendations, venue comparison, report tracking, evidence history, partner/mapper survey mode, map campaign, admin analytics, responsive public landing site, and polished desktop/tablet layouts are planned, not complete. Student login and the academic hub were coursework additions and are archived outside the active app.

Every screen needs loading, empty, error, offline/stale and permission-denied states where applicable. Add a screenshot/test matrix covering 320/360 px phone, common phone, tablet, desktop, English, Urdu RTL, default and 200% text scale, keyboard, and TalkBack/VoiceOver tasks.

## Capture plan

Capture Explore, filter sheet, map/list, venue detail, evidence history, report form, report status, moderation, settings, Urdu RTL and desktop layouts. Record browser/version, viewport, build ID and local-only storage state. Do not substitute generated mockups for live app evidence.

