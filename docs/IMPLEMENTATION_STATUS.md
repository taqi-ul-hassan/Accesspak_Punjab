# Implementation status

Updated 2026-12-16. Status describes the active application. IN PROGRESS means a usable subset exists and the full specification remains open. No screen has complete backend, localization, accessibility, and test evidence.

| ID | Screen | Route or presentation | Source | UI | Backend | Validation | Localization | Accessibility | Test | Known issue |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 01 | Splash screen | Integrated flow | lib/features/onboarding/onboarding_flow.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 02 | Welcome screen | Integrated flow | lib/features/auth/auth_screens.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 03 | Discovery onboarding | Integrated flow | lib/features/onboarding/onboarding_flow.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 04 | Community onboarding | Integrated flow | lib/features/onboarding/onboarding_flow.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 05 | Language selection | Integrated flow | lib/features/onboarding/onboarding_flow.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 06 | Login | Integrated flow | lib/features/auth/auth_screens.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 07 | Registration | Integrated flow | lib/features/auth/auth_screens.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 08 | Forgot password | Integrated flow | lib/features/auth/auth_screens.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 09 | Reset password | Integrated flow | lib/features/auth/auth_screens.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 10 | Explore map | Home tab | lib/features/map/map_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Map landing shares query, city, category and facilities with list. Clusters, GPS and bounded search pending. |
| 11 | Search places | Existing route or widget | lib/features/map/map_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 12 | Search results | Existing route or widget | lib/features/discovery/discovery_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 13 | Advanced accessibility filters | Existing route or widget | lib/features/discovery/filters.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 14 | Venue categories | Integrated flow | lib/features/discovery/category_nearby_screens.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 15 | Category-specific places | Integrated flow | lib/features/discovery/category_nearby_screens.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 16 | City selection | Existing route or widget | lib/features/map/map_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 17 | Nearby places | Standalone; not linked | lib/features/discovery/category_nearby_screens.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Nearby requires GPS integration; preview is a reusable widget, not a complete map preview. |
| 18 | Map venue preview | Standalone; not linked | lib/features/discovery/category_nearby_screens.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Nearby requires GPS integration; preview is a reusable widget, not a complete map preview. |
| 19 | Saved places | Existing route or widget | lib/features/saved/saved_screen.dart | IMPLEMENTED | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 20 | Venue overview | Existing route or widget | lib/features/venues/venues_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 21 | Entrance accessibility | Integrated flow | lib/features/venues/venue_sections.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 22 | Indoor accessibility | Integrated flow | lib/features/venues/venue_sections.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 23 | Washroom accessibility | Integrated flow | lib/features/venues/venue_sections.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 24 | Parking and transport accessibility | Integrated flow | lib/features/venues/venue_sections.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 25 | Sensory and communication accessibility | Integrated flow | lib/features/venues/venue_sections.dart | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 26 | Photo gallery | Existing route or widget | lib/features/venues/gallery.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 27 | Community reviews | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 28 | Contribution dashboard | Home tab | lib/features/contribute/contribute_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Local contribution entry opens Add place and report history. Authenticated tracking pending. |
| 29 | Add a new place | Existing route or widget | lib/features/venues/add_place.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 30 | Map location picker | Integrated flow | lib/features/contribute/contribution_journey.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 31 | Venue information form | Integrated flow | lib/features/contribute/contribution_journey.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 32 | Structured accessibility survey | Integrated flow | lib/features/contribute/contribution_journey.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 33 | Upload evidence photos | Integrated flow | lib/features/contribute/contribution_journey.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 34 | Review and submit | Integrated flow | lib/features/contribute/contribution_journey.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 35 | Submission confirmation | Integrated flow | lib/features/contribute/contribution_journey.dart | IN PROGRESS | IN PROGRESS | NOT STARTED | NOT STARTED | NOT STARTED | IN PROGRESS | Functional local flow or section; cloud, localization, accessibility and broader tests remain. |
| 36 | Write a review | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 37 | Report incorrect information | Existing route or widget | lib/features/reports/reports_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 38 | Community home | Home tab | lib/features/community/community_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Displays approved observations from this device and opens report details. Shared community feed pending. |
| 39 | Contributor leaderboard | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 40 | Achievements and badges | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 41 | Accessibility mapping guide | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 42 | User profile | Home tab | lib/features/profile/profile_screen.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Opens saved places, reports, settings, and backup. Cloud account profile pending. |
| 43 | Edit profile | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 44 | Accessibility preferences | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 45 | My contributions | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 46 | My reviews | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 47 | Notifications | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 48 | Application settings | Existing route or widget | lib/features/settings/settings.dart | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | IN PROGRESS | Existing local workflow covers a subset. Cloud and full UX requirements pending. |
| 49 | Privacy and account management | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 50 | Business dashboard | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 51 | Claim a venue | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 52 | Manage business listing | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 53 | Submit accessibility updates | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 54 | Admin dashboard | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 55 | Manage users | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 56 | Manage venues | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 57 | Verify accessibility assessments | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 58 | Manage reported content | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 59 | Approve business claims | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |
| 60 | Analytics and statistics | Planned | — | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | NOT STARTED | Pending implementation. |

## Non-UI feature checklist

- [x] Hive snapshot, backup, and seed import retained
- [x] Scenario observations projected as unknown
- [ ] Central Firestore sync and offline outbox
- [ ] Firebase identity, roles, and secure moderation
- [ ] Storage evidence with owner-bound rules
- [ ] Marker clustering and GPS discovery
- [ ] Structured English and Urdu localization
- [ ] Native device accessibility review
