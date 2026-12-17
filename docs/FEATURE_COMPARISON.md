# Competitive feature comparison

Legend: **Yes** = explicitly documented; **Partial** = documented in a limited/qualified form; **Unknown** = not established by reviewed official public sources. AccessPak status reflects the current source plus a successful local web startup smoke check; the complete test suite is not passing yet.

| Capability | Sociability | AccessNow | AccessAble | Wheelmap | AXS Map | Euan’s Guide | Map4Accessibility | AccessPak current |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Place discovery/search | Yes | Yes | Yes | Yes | Yes | Yes | Yes | Yes, seeded directory |
| Interactive map | Yes | Yes | Partial | Yes | Yes | Partial | Yes | Yes, coordinate-backed seed |
| Needs/profile-based filtering | Yes | Partial | Symbols/search | Partial | Partial | Partial | Multi-impairment goals | Partial, facility filters; personalized profile absent |
| Facility-level detail | Yes | Features/tags | Yes, highly detailed | Partial | Entrance/interior/restroom | Review text | Multi-domain questionnaire | Yes, venue-specific checklist |
| Measured physical data | Partial | Unknown | Yes | No, summary-oriented | Partial | Optional review details | Assessment-specific | Current schema supports facts, consistent measurement protocol absent |
| Photos/media | Yes | Yes | Yes | Partial | Yes | Photo/video/audio | Field data | Reference and venue images; report photo workflow present |
| Community review/report | Yes | Yes, quick + detailed | Suggest venue/contact | Yes | Yes | Yes, rich lived experience | Yes | Yes, report form |
| Trained/expert assessment | Trained mappers | AccessNow Verified | Trained surveyors | Unknown | Unknown | Unknown | Co-designed field walks | No formal trained assessment workflow established |
| Verification distinction | Mapper-checked verified tags | Expert-led Verified program | In-person surveyed guide | Unknown/unknown marker | Unknown | Publication workflow; rubric unknown | Double-check stated as project goal | Review centre exists; scenario/evidence distinction requires strengthening |
| Moderation/review | Human review for verified tags | Unknown | Survey quality process | Community edits | Unknown | Submission is published after review | Project testing described | Local admin review flow; runtime tests needed |
| Unknown state | Yes/implicit | Yes/implicit | Detail-level facts | Explicit grey | Unrated possible | Not standardized in review guide | Neutral/unknown-like | Needs verification |
| Low-friction contribution | Yes | Yes | Venue suggestion | Yes | Yes | Draft autosave/multiple media | Field mapping | Report workflow exists; quick feature contribution improvement opportunity |
| Mapathons/campaigns | Organization projects | MapMissions | Partner commissioning | Events/Pro mapping actions | Mapathons | Community activities | Exploratory walks/service learning | No campaign-management workflow identified |
| Admin/partner tools | Business managed processes | Verified programs | Partner guides | Wheelmap Pro | Mapathon tooling | Venue contact/reviews | HEI project structure | Local review queue; no analytics dashboard identified |
| Analytics dashboard | Unknown | Unknown | Quality operations, public dashboard unknown | Pro evaluation support | Unknown | Unknown | Project monitoring | No product analytics dashboard identified |
| AI | Smart tags and alt text with human checking | Unknown | Unknown | Unknown | Unknown | Unknown | Unknown | None identified |
| Localization | Unknown | Global language support not verified here | UK/Ireland focus | Yes, 33 languages reported | Unknown | UK-focused English sources | European case studies | English and Urdu/RTL support |
| Offline operation | Unknown | Unknown | Unknown | Web needs internet per FAQ | Unknown | Draft autosaves; offline unknown | Published app description says online-only | Hive local directory and reports; Firebase sync is inactive |
| Open data/technical architecture | Unknown | Google Maps place search; stack unknown | Unknown | OSM/ODbL and accessibility.cloud | Google Places for venue search; stack unknown | Unknown | Published PWA + Laravel REST + MySQL example | Flutter + Hive local storage; Firebase Core/Firestore groundwork remains but the app does not initialize or sync it |
| Public API | Unknown | Unknown | Unknown | Data access via accessibility.cloud; API specifics unknown | Unknown | Unknown | Unknown | No public API |
| Accessibility of the app itself | Public conformance unknown | Public conformance unknown | Accessibility symbols; full conformance unknown | Non-color marker shapes reported | Unknown | Media-rich interface; conformance unknown | Digital accessibility is a stated assessment area | Flutter a11y support exists; conformance not audited |

## Sources

- [Sociability product](https://www.sociability.app/), [data sources](https://www.sociability.app/faqs/where-sociability-gets-accessibility-information), [smart tags](https://www.sociability.app/faqs/how-do-smart-tagging-and-smart-alt-text-work)
- [AccessNow FAQ](https://accessnow.com/faq/), [2025 app update](https://accessnow.com/blog/whats-new-in-the-accessnow-app/), [AccessNow programs](https://accessnow.com/programs/)
- [AccessAble surveyors](https://www.accessable.co.uk/faqs-around-our-surveyors), [Detailed Access Guides](https://www.accessable.co.uk/what-is-an-access-guide)
- [Wheelmap about](https://news.wheelmap.org/en/about-wheelmap/), [FAQ and rating criteria](https://news.wheelmap.org/en/FAQ/), [Wheelmap Pro](https://news.wheelmap.org/en/solutions-with-wheelmap-pro/)
- [AXS Map about](https://www.axsmap.com/about-us), [FAQ](https://axsmap.com/faq)
- [Euan’s Guide review guide](https://www.euansguide.com/how-to-write-a-great-review)
- [Map4Accessibility methodology](https://map4accessibility.eu/what-do-we-do/), [open-access book](https://map4accessibility.eu/wp-content/uploads/2024/11/PR5_-Open-Access-Book_Map4accessibility.pdf)
- AccessPak repository inspection: `README.md`, `pubspec.yaml`, `lib/main.dart`, `lib/features.dart`, `assets/accesspak_places_seed_v3.json`, `firestore.rules`, `storage.rules`, `test/widget_test.dart`, and `docs/PROGRESS.md`.
