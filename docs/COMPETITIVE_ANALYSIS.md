# International competitive analysis: AccessPak Punjab

**Research date:** 15 December 2026. This is a desk review of public official product pages, help material and project publications. It is not a hands-on audit of every native app build or a claim that every advertised feature is available in every region/account.

## Executive summary

The seven services demonstrate complementary strategies. Sociability is the closest discovery UX reference: accessible map search, needs-based filters, detailed place information, photos, and an explicitly tiered mix of mapped, community and human-checked information. AccessNow shows how quick community contributions can be combined with expert-led assessment programs. AccessAble is the strongest model for measured, structured, in-person venue audits and factual detail. Wheelmap demonstrates a low-friction, multilingual geospatial contribution model built on OpenStreetMap, with a compact green/orange/red/unknown status. AXS Map structures observations around entrance, interior and restroom and organizes mapathons. Euan’s Guide centers lived experience and rich reviews, with multiple media and optional access requirements. Map4Accessibility combines community mapping with co-design and service-learning, and publishes a technically detailed PWA example.

AccessPak already has a broad seeded directory (90 places, 22 cities), venue-specific checklists, maps, local saved places, reports, review workflow, English/Urdu and a local cache. Its key gap is the evidence and system foundation: current directory facts are dynamic maps; verified states/scenarios need stronger separation; data and reports are primarily local while the academic area uses Firestore; and the report image Storage rules need stricter ownership checks. AccessPak should combine measured checklists, accessible map-first discovery, quick contributions, explicit evidence provenance and low-bandwidth bilingual use, designed for Punjab with local disability organizations and venue partners.

## Platform findings

### 1. Sociability — primary UI/UX benchmark

- **Verified:** Its official site describes map and place search, accessibility filters, detailed information such as entrances/lifts/toilets/lighting, photos, community place additions and “Sweet or Sour” experience reviews. It reports UK-focused coverage and worldwide use. Its profile/filter flow names needs including step-free access and warm lighting. [Official product page](https://www.sociability.app/)
- **Evidence:** Sociability says most information is gathered by trained mappers, with additional organization projects, managed business contributions and community submissions. It describes AI smart tagging/alt text suggestions; only tags checked by a mapper can be marked Sociability Verified. [Data sources](https://www.sociability.app/faqs/where-sociability-gets-accessibility-information) · [AI workflow](https://www.sociability.app/faqs/how-do-smart-tagging-and-smart-alt-text-work)
- **UX implication:** Keep map/list discovery, filters, photos, and place detail easy to scan; make evidence class visible; present AI as assistance requiring human review.
- **Unknown:** Independent performance of verification, exact current app accessibility conformance, offline coverage, technical stack, and availability of each feature across regions were not established by these public pages.

### 2. AccessNow — community and verification benchmark

- **Verified:** Community reviews give an overall accessible/partially/not accessible rating, relevant feature tags, and personal text. The official FAQ documents Google Maps place search and an account requirement for contribution. [FAQ](https://accessnow.com/faq/)
- **Current contribution flow:** A 2025 product update says contributors can provide quick ratings, add features or photos without writing a full review. Place details are organized as About, Features, Photos, Reviews. [Product update](https://accessnow.com/blog/whats-new-in-the-accessnow-app/)
- **Verification:** AccessNow Verified is described as expert-led assessments for businesses, tourism boards, and outdoor destinations, supplemented by ongoing community input. [Programs](https://accessnow.com/programs/)
- **UX implication:** Permit progressive contribution (one feature/photo now, narrative later) while retaining overall context and a distinct expert-assessed state.
- **Unknown:** Public materials reviewed do not fully specify moderation queues, disagreement resolution, offline operation, database/API architecture, or all profile options.

### 3. AccessAble — institutional assessment benchmark

- **Verified:** AccessAble describes detailed guides based on on-site visits by trained surveyors, using measurements, photographs and discussions with venue staff. The collection template can hold over 1,000 pieces of information per venue and was developed with disability groups. It says guides use factual detail rather than an overall judgment of “good/bad”; a quality-managed process and revisits are described. [Surveyor FAQ](https://www.accessable.co.uk/faqs-around-our-surveyors) · [Guide methodology](https://www.accessable.co.uk/what-is-an-access-guide)
- **UX implication:** Ask observable, measurable questions; show facts and dimensions so a visitor can decide what works for them; explain dates and refresh expectations.
- **Trade-off:** A high-detail trained survey is costly and slower to scale than a community pin. Use this for priority venues and as the model for a paid/partner assessment tier, not the only path to coverage.
- **Unknown:** Public sources reviewed do not establish an open data/API policy, offline capability, or internal database stack.

### 4. Wheelmap — geospatial benchmark

- **Verified:** Wheelmap uses OSM data, permits users to find/add/rate public places, reports multilingual availability, and exposes data through accessibility.cloud. Its core status distinguishes fully, partially, not wheelchair accessible, and unknown. Entrance and reachable interior rooms drive the high-level rating; toilet accessibility is a separate attribute where applicable. [About](https://news.wheelmap.org/en/about-wheelmap/) · [Rating FAQ](https://news.wheelmap.org/en/FAQ/)
- **UX implication:** Map-first browsing, a low-friction status vocabulary, a clear unknown state, and open geospatial data can reduce coverage barriers. Marker shapes as well as color help distinguish status.
- **Limit:** The compact wheelchair rating is not a full multi-disability assessment; Wheelmap itself explains that door weight/swing are not captured by its top-level system.
- **Unknown:** Current app release details and offline-edit behavior were not verified for this review.

### 5. AXS Map — structured review and mapping events

- **Verified:** AXS describes ratings across Entrance, Interior and Restroom, with accessible/caution/alert states. Its FAQ lists observable considerations such as steps, ramps, reserved parking, door width, elevator, stall size, supports, lighting, noise and service dogs. It supports public viewing without account and account-based reviews, and promotes community mapathons. [About and rating system](https://www.axsmap.com/about-us) · [FAQ](https://axsmap.com/faq)
- **Privacy/technical signals:** AXS privacy material states location can be used for nearby venues/mapathon routes and may be transmitted to its backend, and mentions third-party mapping/analytics. [Privacy policy](https://www.axsmap.com/privacy-policy)
- **UX implication:** Group a venue walk by journey phases, add mapathon/campaign support, and let a visitor browse before signing up.
- **Unknown:** Moderation service levels, review verification rules, current offline behavior, and backend technology were not independently confirmed.

### 6. Euan’s Guide — lived-experience reviews

- **Verified:** Its review guidance supports autosaved drafts; text; photo, video or audio; an overall experience rating; optional access requirements; and details on access, transport, toilets, staff, sensory environment and alternative communication formats. It says contributors are emailed when a submitted review is published. [How to write a review](https://www.euansguide.com/how-to-write-a-great-review)
- **UX implication:** Make contribution flexible, save drafts, and capture lived experience that a checklist misses (staff interaction, sensory context, unexpected barriers).
- **Unknown:** The specific moderation rubric, review ranking algorithms, technical stack, and offline support were not confirmed from the page reviewed.

### 7. Map4Accessibility — co-design and civic mapping

- **Verified:** The project describes multi-stakeholder co-design with HEIs, disabled people, students, local citizens, experts and city actors; exploratory urban walks; geolocated accessibility information; and testing digital accessibility/UI/content contribution. [Project work](https://map4accessibility.eu/what-do-we-do/) · [project goals](https://map4accessibility.eu/the-project/)
- **Published technical example:** Its open-access book describes a PWA frontend with PHP/Laravel REST API, MySQL, Google Maps integration and online-only operation for the described implementation. It describes A* routing customized around disability categories and reported barriers. This is a documented project design, not evidence that every current deployment uses this stack. [Open-access book](https://map4accessibility.eu/wp-content/uploads/2024/11/PR5_-Open-Access-Book_Map4accessibility.pdf)
- **UX implication:** Pair app development with co-design and exploratory audits; test both the app and the field contribution process with disabled participants.
- **Unknown:** Current production uptime, live data coverage and whether the published stack remains current were not confirmed.

## Cross-platform lessons

1. **There is no single “accessibility score” that serves everyone.** Pair a simple summary with explicit facility facts and profile-relevant filtering.
2. **Unknown is useful information.** Do not collapse missing evidence into available/unavailable.
3. **Evidence source and age matter.** Trained audit, user-submitted report, venue claim and machine suggestion need distinct labels.
4. **Personalization should expose relevant facts, not hide caveats.** A filter result must explain which needs matched and what remains unknown.
5. **Contribution should be small and resumable.** Quick feature/photo contribution complements detailed review and trained survey.
6. **Mapping is a means to reach usable detail.** The last indoor/entrance/toilet barrier is often not represented by a point or route.
7. **Coverage requires operations.** Mapathons, venue partnerships, scheduled refreshes and community co-design are product capabilities, not marketing extras.

## Research limits

Official pages describe vendor/project claims and intended design. This review does not claim hands-on testing of the native apps, source-code review of proprietary services, independent validation of coverage statistics, or independent certification of platform accessibility. Unstated capabilities are marked unknown rather than assumed absent.
