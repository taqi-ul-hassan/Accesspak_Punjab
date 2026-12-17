# AccessPak Punjab — other cities research seed dataset

**Accessed:** 2026-12-09  
**Cities chosen:** Okara and Pakpattan first, because with Sahiwal they complete **Sahiwal Division** — a realistic survey territory for a student team — plus two Lahore transport-system records as a contrast case where accessibility is actually documented.

**Headline finding:** The pattern from Sahiwal repeats. Official sources give identity/address/contact (PHIMC hospital coordinates, university/college pages, DGIP passport list, Special Education Department, bank locators), but almost never accessibility features. Exceptions worth noting:

1. **Bank AL Habib** publishes its own “List of Wheelchair Accessible Branches”, including Okara (Mandi Road) — and, relevant to the Sahiwal dataset, a Sahiwal branch at Plot 205/RH B-VII, Liaqat Road. The list does not define scope or show a date in the extract, so it is a strong claim to verify, not yet “Confirmed available”.
2. **Lahore Metrobus**: the Punjab Mass Transit Authority itself confirms level boarding, platform sliding doors and escalators.
3. **Orange Line**: a 2026 access-audit study of 10 stations documents both features and failures — vendor encroachment, insufficient ramp slopes, poor restroom maintenance, inaccessible ticket counters, unreliable emergency evacuation. Use its method to design the AccessPak survey form.

**Every place record remains “Needs on-site verification.”** No place is certified accessible. Personal mobile numbers were excluded; coordinates are pins, not confirmed entrances.

## Summary table (full fields in CSV)

| City | Place | Category | Accessibility evidence | Status |
|---|---|---|---|---|

| Okara | District Headquarter Hospital (DHQ) Okara — City | Hospital | None confirmed in sources checked. | Needs on-site verification |
| Okara | District Headquarter Hospital (DHQ) Okara — South City | Hospital | None confirmed in sources checked. | Needs on-site verification |
| Okara | University of Okara | University | None confirmed in sources checked. | Needs on-site verification |
| Okara | Govt. Post Graduate / Graduate College (Boys), Okara | College | None confirmed in sources checked. | Needs on-site verification |
| Okara | Deputy Commissioner Office, Okara | Government office | None confirmed in sources checked. | Needs on-site verification |
| Okara | District Courts, Okara | Court / government office | None confirmed in sources checked. | Needs on-site verification |
| Okara | NADRA Registration Centre, Okara | Government service centre | None confirmed in sources checked. | Needs on-site verification |
| Okara | Regional Passport Office, Okara | Government office | None confirmed in sources checked. | Needs on-site verification |
| Okara | Police Khidmat Markaz, Okara | Government service centre | None confirmed in sources checked. | Needs on-site verification |
| Okara | Okara Railway Station | Transport — railway station | None confirmed in sources checked. | Needs on-site verification |
| Okara | General Bus Stand, Okara | Transport — bus stand | None confirmed in sources checked. | Needs on-site verification |
| Okara | Jinnah Park, Okara | Park | None confirmed in sources checked. | Needs on-site verification |
| Okara | The Bank of Punjab — M.A. Jinnah Road Branch, Okara (0018) | Bank | None confirmed in sources checked. | Needs on-site verification |
| Okara | Bank AL Habib — Okara Branch | Bank | Bank-published list explicitly includes Okara branch in its 'List of Wheelchair Accessible Bank AL Habib Branches'. Scope of 'wheelchair … | Needs on-site verification |
| Okara | Govt. Higher Secondary School of Special Education (HI), Okara | Special education school | Institutional purpose only: official department lists it for hearing-impaired children. Building features not confirmed. | Needs on-site verification |
| Pakpattan | District Headquarter Hospital (DHQ) Pakpattan | Hospital | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | Govt. Faridia Graduate / Post Graduate College, Pakpattan | College | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | Deputy Commissioner Office, Pakpattan | Government office | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | District Courts, Pakpattan | Court / government office | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | NADRA Registration Centre, Pakpattan | Government service centre | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | Regional Passport Office, Pakpattan | Government office | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | Police Khidmat Markaz, Pakpattan | Government service centre | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | Pakpattan Railway Station | Transport — railway station | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | General / New Bus Stand, Pakpattan | Transport — bus stand | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | The Bank of Punjab — Pakpattan Branch (0042) | Bank | None confirmed in sources checked. | Needs on-site verification |
| Pakpattan | Govt. Secondary School of Special Education for HIC, Pakpattan | Special education school | Institutional purpose only: official department lists it for hearing-impaired children. Building features not confirmed. | Needs on-site verification |
| Pakpattan | Shrine of Baba Farid, Pakpattan | Shrine / community facility | Travel-guide claim only: main entrance and parking lot are wheelchair accessible. Not independently confirmed. | Needs on-site verification |
| Lahore | Orange Line Metro Train (system record) | Transport — metro system | Secondary guides report elevators/escalators and wheelchair accessibility; 2026 access-audit study of 10 stations confirms accessibility … | Needs on-site verification |
| Lahore | Lahore Metrobus (system record) | Transport — BRT system | Official PMA page confirms level boarding, platform sliding doors and escalators. Older news report says elevators/lifts at each entrance… | Needs on-site verification |

## Suggested survey order

- **Okara (14 pilot + 1 with permission):** both DHQ sites, University of Okara (separate trip), Govt Graduate College, DC Office, District Courts, NADRA, Passport Office, Police Khidmat Markaz, Railway Station, General Bus Stand, Jinnah Park, Bank of Punjab, Bank AL Habib (verify the wheelchair-accessible claim first — it is the only bank-published claim in the division), special-education school with permission.
- **Pakpattan (11 + shrine outside Urs):** DHQ (including wheelchair-provision process), Faridia College, DC Office, District Courts, NADRA, Passport Office, Police Khidmat Markaz, Railway Station, Bus Stand, Bank of Punjab, special-education school with permission, Baba Farid shrine outside Urs with administration permission.
- **Lahore:** do not add system records to the app as places. Survey station by station, starting with interchange/central stations, recording lift uptime on the day.

## Claims needing verification (beyond all accessibility features)

- Okara: DHQ City phone (9200140 vs 9200091), DHQ South City phone formatting, college name/gate, District Complex gates/parking today, NADRA phone, railway pin discrepancy, Bank AL Habib claim scope/currency.
- Pakpattan: DHQ wheelchair-provision complaint, college name, DC-office landline and coordinates, courts phone, NADRA/passport/bank/special-school coordinates, General vs New Bus Stand identity, shrine entrance/parking claim and Urs crowd arrangements.
- Lahore: per-station lift/escalator working status, ramp slopes, ticket-counter heights, toilets, evacuation.

## Files

- `accesspak_other_cities_seed_dataset.csv` — 29 records with all requested fields plus discrepancy notes and survey checks.
- `accesspak_other_cities_app_seeds.json` — records with sourced coordinates in app seed shape (unknown-coordinate and Lahore system records excluded); all facilities “Needs verification”.
- `build_other_cities.py` — reproducible builder.

## Source list


- https://phimc.punjab.gov.pk/shwldiv
- https://pshealthpunjab.gov.pk/Home/DHQ
- https://api.uo.edu.pk/contact
- https://hed.punjab.gov.pk/pcs_postgrd
- https://pk.asiafirms.com/punjab/government-post-graduate-college-for-boys-1691560.html
- https://okara.punjab.gov.pk/administration
- https://www.dawn.com/news/print/1390884
- https://docslib.org/download/11605880/district-wise-address-of-d-sj-and-civil-judges-xlsx
- https://branches.pk/branch-detail/NADRA-Registration-Centers-Okara-Branch
- https://www.nadra.gov.pk/
- https://dgip.gov.pk/contactus/offices.php
- https://fc.punjab.gov.pk/
- https://pakistaninformations.blogspot.com/2019/05/punjab-police-khidmat-markaz-address-phone-number.html
- https://en.wikipedia.org/wiki/Okara_railway_station
- https://pk.worldorgs.com/catalog/okara/freight-forwarding-service/general-bus-stand
- https://en.wikipedia.org/wiki/Parks_in_Okara
- https://mapcarta.com/N7397334377
- https://www.bop.com.pk/Branch-Network
- https://www.bankalhabib.com/ur/files/documents/List-of-Wheelchair-Accessible-Bank-AL-Habib-Branches.pdf
- https://sed.punjab.gov.pk/node/44
- https://gfgc.edu.pk/
- https://pakpattan.punjab.gov.pk/administration
- https://pakistantenders.pk/tender/1908-public-auction-of-government-owned-shop-leases-in-pakpattan-and-arifwala-by-deputy-commissioner-pakpattan
- https://pk.near-place.com/district-courts-pakpattan-farid-nagar-road-pakpattan
- https://branches.pk/branch-detail/NADRA-Pakpattan-Branch
- https://punjabpolice.gov.pk/node/3601
- https://en.wikipedia.org/wiki/Pakpattan_railway_station
- https://pakpattan.punjab.gov.pk/node/8
- https://pk.near-place.com/bus_station/pakpattan
- https://transport.punjab.gov.pk/system/files/Sahiwal%20Bus%20Stand_0.pdf
- https://www.bop.com.pk/Locator.aspx?sitemap=1
- https://en.wikipedia.org/wiki/Shrine_of_Baba_Farid
- https://trek.pk/travel-info/events/urs-of-baba-farid
- https://trekmate.pk/explore/ajodhan-historical-name-of-pakpattan-pakpattan
- https://jacces.org/index.php/jacces/article/download/677/311/3451
- https://www.graana.com/blog/orange-train-lahore-route-ticket-and-more/amp/
- https://pma.punjab.gov.pk/index.php/lahore-metrobus-system
- https://pakobserver.net/govt-to-provide-facilities-for-pwds-at-metro-bus-service/

All sources accessed 2026-12-09; publication dates in CSV where shown.
