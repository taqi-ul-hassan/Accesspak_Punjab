# UI/UX benchmarks and AccessPak direction

## Benchmark observations

### Sociability: primary discovery experience

Its public product page presents a recognizable sequence: discover through map/search, filter for access needs, inspect detailed venue facts and photos, then contribute an experience. The profile/filter concept uses needs such as step-free access and lighting; place pages show access alerts, photos and feature details. Its public materials distinguish mapper-checked “Verified” tags from AI suggestions. [Sociability](https://www.sociability.app/) · [verification and data sources](https://www.sociability.app/faqs/where-sociability-gets-accessibility-information)

**Apply:** make one clear search entry point; keep filters tied to the active profile; let a place preview surface its most relevant barriers and unknowns; expose evidence date/source near each result. Do not copy its visual identity or exact screen design.

### Complementary patterns

- **AccessNow:** separate About, Features, Photos and Reviews; quick ratings/photos avoid requiring a long narrative for every contribution. [Product update](https://accessnow.com/blog/whats-new-in-the-accessnow-app/)
- **AccessAble:** provide measurement and route context instead of a single good/bad label; explain who surveyed and when. [Guide methodology](https://www.accessable.co.uk/what-is-an-access-guide)
- **Wheelmap:** map markers need both color and shape/status text, and “unknown” should be explicit. [Rating FAQ](https://news.wheelmap.org/en/FAQ/)
- **AXS Map:** grouped entrance/interior/restroom questions create a learnable venue-walk mental model. [Rating system](https://www.axsmap.com/about-us)
- **Euan’s Guide:** allow drafts and multiple media, and capture sensory/staff/transport experiences alongside physical access. [Review guidance](https://www.euansguide.com/how-to-write-a-great-review)
- **Map4Accessibility:** map field observations with local co-design and use exploratory walks to test the contribution workflow. [Method](https://map4accessibility.eu/what-do-we-do/)

## Recommended AccessPak information architecture

1. **Explore** — search by venue, locality, landmark or category; show map/list toggle, nearby option, and accessible summary with confidence/recency.
2. **Filter** — choose a saved or temporary access profile, then refine by venue-relevant facilities. Each criterion distinguishes “required”, “nice to have”, and “avoid”; unknown is filterable and not silently treated as passing.
3. **Place detail** — About, Access, Photos, Community reports. Start with a journey sequence: getting there → approach/parking → entrance → circulation → service/facility → exit. Only show applicable checks.
4. **Evidence detail** — status, measured value where applicable, evidence class, observed date, review date, source, and a short explanation. Visibly separate official venue information, trained audit, approved community observation, pending report and private scenario.
5. **Contribute** — allow a single feature/photo correction or a fuller structured walk-through. Explain the evidence and privacy rules before upload. Save drafts and indicate pending review.
6. **Profile and preferences** — opt-in needs that control sorting/filtering; no diagnosis collection. Let people use the app without registration for discovery when security and product policy permit.
7. **Partner/reviewer console** — queue, evidence review, correction history, overdue records, coverage and response metrics, with role-limited access.

## Interaction and visual direction

- Use a map/list split responsive to screen size. Default to list when map tiles, location permission or screen-reader interaction is a barrier.
- Keep facility status compact in cards; show detail and provenance after opening. Use icon + text + shape, never color alone.
- Keep unknown count visible in search results. A venue with many unknowns should not look fully assessed because a completeness percentage is high.
- Design prominent “last checked” and “evidence type” labels with plain language. Distinguish place identity photo from actual accessibility evidence image.
- Use short contribution stages, prefilled venue context, draft autosave, undo/correction history, and accessible confirmation.
- Support low bandwidth: small thumbnails, optional full-resolution evidence, image compression, cached text and map/list fallback.
- Preserve English and Urdu/RTL from layout foundation, including mirrored controls and mixed Urdu/Latin place names.

## Usability research plan

Co-design with wheelchair users, blind/low-vision users, Deaf/hard-of-hearing users, neurodivergent users, caregivers, local disability organizations, venue managers and public agencies in Punjab. Test real tasks: find a hospital entrance, compare campus buildings, identify a usable restroom, check freshness, submit a correction, and navigate in Urdu with enlarged text. Track task completion, misinterpretation of unknown vs unavailable, time, abandonment, keyboard/screen-reader success, and trust calibration.

No competitor has a confirmed conformance level from this desk review. Treat conformance as unverified until tested.
