# AccessPak architecture and actors

## Running local app

```mermaid
flowchart TD
  Bootstrap --> Hive
  Bootstrap --> Shell
  Shell --> Explore
  Shell --> Map
  Shell --> Saved
  Shell --> Reports
  Explore --> Venue
  Venue --> Survey
  Survey --> Reports
  Reports --> Review
  Review --> Snapshot
  Backup --> Snapshot
  Snapshot --> Hive
```

## Local domain and storage

```mermaid
erDiagram
  PLACE ||--o{ FACILITY_RECORD : contains
  PLACE ||--o{ REPORT : concerns
  REPORT o|--o| FACILITY_RECORD : updates
  PLACE ||--o| BOOKMARK : saved
  PLACE { string id PK }
  REPORT { string id PK string placeId FK string facility string state }
  FACILITY_RECORD { string facility string status string source string date string reportId }
  BOOKMARK { string placeId FK }
```

A bookmark is stored as an ID in a device list. Facility names are keys within each venue. Approval updates both the report decision and the venue in one Hive snapshot write. A new approved report can replace the current fact. Full historical assessments require an additional immutable collection.

## Class relationships

```mermaid
classDiagram
  AccessPakBootstrap --> Db : opens
  AccessPak --> HomeShell
  HomeShell --> Explore
  Explore --> PlaceTile
  PlaceTile --> Details
  Details --> Report
  ReportsScreen --> ReportDetailsScreen
  ReportDetailsScreen --> Db : records decision
  Db --> FacilityObservation : normalizes records
  FacilityObservation --> FacilityStatus
```

## Use cases and planned cloud roles

```mermaid
flowchart LR
  Visitor --> Discover[Discover and inspect a venue]
  Visitor --> Save[Save a venue locally]
  Contributor --> Submit[Submit a facility observation]
  Reviewer --> Decide[Review evidence and record a decision]
  BusinessOwner --> Claim[Claim a business listing]
  Administrator --> Authorize[Decide claims and manage roles]
```

Discovery, bookmarks, submission and review work on local records. The local reviewer screen is available to the device user. Authenticated contributor, reviewer, business owner and administrator roles belong to the planned cloud workflow.
