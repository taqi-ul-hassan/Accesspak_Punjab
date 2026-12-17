# Data quality audit

The bundled JSON contains 90 venues across 22 cities. Existing facility sources include owner-attributed observations, unknown records and explicit sample scenarios. Source labels do not establish independent verification. `FacilityObservation.forDirectory` projects scenario statuses to `Needs verification` while retaining the scenario marker and original scenario status for traceability.

Venue photos and generic facility reference photos must not be presented as on-site evidence. The current UI still needs clearer visual distinction for these media types. Name-based seed matching can merge similarly named venues across cities. Stable ID aliases and a duplicate review are required before a larger import.

Approved local reports update the current facility fact in the Hive snapshot. The design requires an immutable history collection before shared moderation and cloud migration.
