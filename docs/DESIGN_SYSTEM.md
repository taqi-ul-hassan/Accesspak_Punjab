# UI and accessibility system

## Current UI baseline

The existing interface has a branded Explore screen, search, horizontally scrolling venue categories, accessibility filters, photo-led place cards, map, saved places, detail checklist, reports, settings, and English/Urdu switching. Visual consistency, accessible semantics, keyboard/focus review, and responsive breakpoints have not yet been comprehensively validated.

## Proposed design tokens

- **Brand:** deep forest green for primary actions and headings; mint/soft green for selected or contextual surfaces; warm neutral page backgrounds; semantic red/amber/green status colors paired with text and icons.
- **Typography:** one scalable sans-serif family; establish display, title, body, label and caption roles. Avoid conveying status through color alone.
- **Spacing:** 4 px base scale (4, 8, 12, 16, 24, 32, 48); consistent card padding and section gaps.
- **Shape:** restrained 12–20 px corner radius; consistent controls and cards; visible focus outlines and minimum 48 dp touch targets.
- **Components:** accessible search field, filter chips with selected semantics, venue card, evidence/status row, source/observation metadata, empty/loading/error/offline states, report form, review decision summary, and accessible dialog/sheet.

## Responsive behavior

- Phone: one-column discovery and detail flows; bottom navigation only where space permits; sticky actions must not cover content.
- Tablet: constrained reading width, optional two-pane list/detail and wider map layout.
- Desktop/web: centered max-width content, persistent navigation, keyboard-operable map alternatives, no phone-only overflow.
- Validate narrow 320–360 px, common phone, tablet, and desktop sizes with enlarged text.

## Accessibility requirements

1. Semantic names, roles, values, headings, and meaningful image alt text.
2. Full keyboard navigation with logical focus order, visible focus, and no keyboard traps.
3. Screen-reader announcements for filters, loading, errors, report state, and facility status changes.
4. Text and non-text contrast meet WCAG 2.2 AA targets; status always includes a label/icon.
5. System text scaling without clipped controls or hidden actions.
6. Touch targets at least 48 dp where practical; enough spacing to prevent accidental activation.
7. Respect reduce-motion/system contrast preferences; avoid motion-only information.
8. Urdu copy and RTL layouts tested on every primary flow, including map controls and mixed-script addresses.
9. Every map result has an equivalent accessible list and selectable location details.
10. Forms have persistent labels, actionable validation, error focus/announcements, and clear privacy guidance.

## Verification

Use Flutter semantics/widget tests, accessibility guideline checks, browser keyboard checks, screen-reader spot checks, contrast inspection, and screenshots at planned breakpoints. Record tested platform/device and any manual-only gaps.
