# Security review and controls

## Current audited controls

- Firebase project configuration identifies `accesspak`; browser/client configuration is public-client configuration, not a server credential.
- Firestore rules require administrator claim for `/places` writes. Reports require a signed-in creator whose UID matches and initial `pending` state; reads are owner/admin and updates/deletes admin-only.
- Academic paths use custom role claims and enrollment/ownership checks; device token documents are owner-scoped; notification-delivery documents are denied to clients.
- Auth gate requires verified email in current flow. UI checks are not treated as authorization.

## High-priority findings

1. `storage.rules` allows any authenticated user to read all `/reports/{reportId}/{fileName}` files and write to arbitrary report paths, constrained only to less than 10 MB and `image/*`. It is not bound to report UID, state, filename, image signature, or count. **Fix in Emulator Suite before accepting real reports.**
2. Firestore report creation validates pending state and UID but has limited schema allowlisting, length/type/date constraints, and facility-to-place validation. Add strict validation.
3. Admin role claims require trusted provisioning. Keep role tools server-side and document revocation/ID token refresh.
4. Privacy notice still has placeholder project owner contact details; complete before public release.
5. No end-to-end App Check, abuse/rate limiting, data retention/delete automation, or full audit-log review was verified in this pass.

## Required controls

- Default-deny Firestore/Storage rules; strict field allowlists, size and content validation, owner/path/state binding, reviewer/admin separation and audit trail.
- Rate limit account/report creation and uploads; sanitize notes, reject personal/unsafe photo content, strip geolocation EXIF where policy requires.
- Minimize precise location collection; ask permission only for a clear nearby feature and provide manual locality search.
- Keep personal accessibility preferences optional and private; provide export/delete controls.
- Protect Firebase Admin credentials, VAPID private material and signing keys outside the client and repository.
- Use emulator/test project only. No live writes, deploys, rules changes or billing changes under the current research task.

## Emulator security test matrix

| Identity | Read public venue | Create report | Read report/photo | Write photo | Approve observation |
| --- | --- | --- | --- | --- | --- |
| Anonymous | Allowed only if product policy says public | Denied | Denied/private | Denied | Denied |
| Owner | Public + own | Own pending only | Own, subject to state | Own pending attachment only | Denied |
| Different signed-in user | Public + own | Own pending only | Denied for other owner | Denied for other owner | Denied |
| Reviewer | Public + authorized queue | Own report only | Queue according to role | No arbitrary upload | Review-only actions |
| Administrator | Public + admin operations | Own/report policy | Audited admin scope | Policy-bound | Allowed with reason/audit |

Also test malformed fields, state transitions, path traversal, oversized/incorrect MIME/content, excessive attachments, deleted/rejected report cleanup, claim absence/refresh, and offline queued submission. Avoid broad admin powers without explicit project policy.
