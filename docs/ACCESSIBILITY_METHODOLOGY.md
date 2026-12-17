# Accessibility assessment and evidence methodology

## Purpose

Give visitors useful facts for their own decisions, not a universal verdict that a venue is “accessible”. Needs vary, and a place may support one journey while blocking another. This approach is consistent with AccessAble’s fact-based guide principle and UN CRPD Article 9’s coverage of physical environment, transport, information/communications, and services. [AccessAble guide methodology](https://www.accessable.co.uk/what-is-an-access-guide) · [UN CRPD Article 9](https://www.un.org/development/desa/disabilities/convention-on-the-rights-of-persons-with-disabilities/article-9-%20accessibility.html)

## Data states

Use separate values for status and evidence workflow:

- **Facility status:** available, unavailable, needs verification, not applicable.
- **Evidence class:** trained in-person assessment, approved community observation, venue-provided statement, official/source material, imported third-party record, or scenario.
- **Review state:** pending, approved, rejected, stale, superseded, or not required.

“Needs verification” means evidence is absent, old, conflicting, or insufficient. It must not be interpreted as unavailable. “Not applicable” is distinct from unknown. A scenario is never a verified observation and is excluded from public verification metrics and recommendation confidence.

## Assessment journey

Structure questions along the visitor journey rather than a flat universal checklist:

1. **Plan and contact:** appointment/access contact, advance notice, alternative communication, opening/access restrictions.
2. **Travel and approach:** public transport connection, drop-off, accessible parking, surface/crossfall, distance and route obstructions.
3. **Entrance:** step count and height, ramp slope/width/landing/handrails, door clear width and operation, threshold, alternative entrance and whether it is independently usable.
4. **Move around:** step-free route continuity, lift location/size/control/access reliability, doors, turning/transfer space, floor changes, lighting/signage, rest points.
5. **Use the service:** accessible counter/classroom/clinical room/auditorium/park amenity as relevant to that venue profile.
6. **Toilet and personal care:** availability, route, door/clearance, transfer space, supports, basin/controls, changing facilities where applicable, and whether it is open to visitors.
7. **Communication and sensory environment:** visual/audible information, captions/sign language, tactile/Braille/Easy Read availability, noise, lighting and quiet space where relevant.
8. **Safety and exit:** accessible evacuation information and assistance arrangements, only when responsibly assessed by the trained assessor/venue authority.

Questions must be applicable to the venue. A park does not receive a building lift check unless a specific building/facility within it is in scope. A multi-building campus can use building-level sublocations and routes.

## Observation protocol

For each check record:

- Stable facility ID, exact sublocation and route context.
- One of the facility statuses above.
- Observable value/unit where relevant (e.g. measured clear width), method, and limitations; avoid unsupported pass/fail thresholds.
- Observation date, observer type/role, source, and optional notes.
- Photo/audio/video only when needed, consented, safe, and free of identifying bystanders; capture relevant features and avoid relying on stock/reference photos as evidence.
- Review state, reviewer, date, rationale, and superseded observation link.
- Refresh date/expiry policy appropriate to how quickly the feature changes.

An institution directory page establishes the institution’s identity/address; it does not establish that a lift, toilet, ramp or parking bay exists. A generic illustrative image is never evidence of a place’s feature.

## Evidence tiers and confidence

Display evidence type directly; do not collapse it into an opaque score:

| Tier | Evidence | User-facing treatment |
| --- | --- | --- |
| E0 | No place-specific observation or only scenario | Needs verification / illustrative scenario |
| E1 | Venue statement or dated official document | Venue-provided / official source, date shown |
| E2 | Community report awaiting review | Pending community report, not yet reflected as confirmed |
| E3 | Place-specific community observation reviewed for completeness | Reviewed community observation, source/date shown |
| E4 | Trained on-site structured assessment with measurements/photos | Trained on-site assessment, assessor and date shown |

Evidence tier is not a mathematical probability. Freshness, independent agreement, measurement completeness, venue change, and disagreement should be shown as separate factors. Any future confidence model must be calibrated on labeled data, evaluated for disability-group bias, and explainable to users.

## Review and correction

1. Validate report fields, image type/size, report owner, and target place/facility.
2. Keep a report pending until a reviewer checks relevance, place specificity, date, source, safety, consent and personal information.
3. Publish only approved evidence. Preserve the prior record and link supersession/correction rather than erasing history.
4. Where credible reports conflict, show “conflicting reports / needs recheck” and avoid choosing the more convenient claim.
5. Mark likely stale data when venue renovations, equipment failures or time policy require refresh; request recheck without silently changing status.
6. Provide a correction contact and appeal route; track resolution time and reasons.

## Standards and local adaptation

Use a person-centered universal-design approach and consult people with disabilities and representative organizations. UN CRPD Article 9 calls out public buildings, transport, information/communications, services and minimum accessibility standards. [UN CRPD](https://www.un.org/development/desa/disabilities/convention-on-the-rights-of-persons-with-disabilities/article-9-%20accessibility.html) Local survey items should be mapped to applicable Pakistan/Punjab building, transport and service requirements only after qualified legal/technical review. This document does not claim legal compliance or set engineering thresholds.

## App conformance methodology

Assess the app independently from venue accessibility using WCAG 2.2 AA as a web target and equivalent platform accessibility practices for Android/iOS: automated semantics/contrast checks plus keyboard, TalkBack/VoiceOver, text scaling, focus, captions/alternatives, motion, Urdu RTL, and testing with disabled participants. A successful automated scan is not certification.
