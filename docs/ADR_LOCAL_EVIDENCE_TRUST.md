# Decision: legacy local records are not verified evidence

Date: 2026-12-20

## Context

The legacy Hive directory stores facility status, free-text source, and optional report ID in maps. A previous typed adapter treated source phrases such as “on-site verification” and any report ID as enough to label an observation verified. Local backup data can be edited and the development-only local review centre does not enforce a trusted reviewer identity.

## Decision

Converting a legacy venue or report to a typed model never infers verified status from text, status, report ID, or local approval. The UI distinguishes reported availability from a verified observation. Local moderation controls are available only in debug builds and remain device-local. A future cloud adapter may construct a verified observation only from an approved server record protected by authorization rules and carrying reviewer and decision metadata.

## Consequences

Old local observations may display as reported and unconfirmed even if a user previously marked them approved. This is intentionally conservative. It preserves the record and its stated status while avoiding a claim the app cannot validate. Promoting legacy observations requires a reviewed migration with provenance; reusing a photograph or directory listing is insufficient.
