part of '../../main.dart';

class Details extends StatelessWidget {
  const Details(this.id, {super.key});
  final String id;
  @override
  Widget build(BuildContext c) => Scaffold(
    appBar: AppBar(title: Text(text(c, 'Place details', 'جگہ کی تفصیل'))),
    body: ValueListenableBuilder<Box>(
      valueListenable: Db.box.listenable(),
      builder: (_, _, _) {
        final p = Db.places.where((x) => x['id'] == id).firstOrNull;
        if (p == null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.location_off_outlined, size: 48),
                  const SizedBox(height: 12),
                  const Text('This place is not in the current directory.'),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => c.go('/'),
                    child: const Text('Explore places'),
                  ),
                ],
              ),
            ),
          );
        }
        final facts = Map<String, dynamic>.from(p['facilities'] as Map);
        final checklist = checklistFor(p);
        final counts = checklistStatusCounts(p);
        final heroFact = leadFacilityFor(p);
        final heroImage =
            p['venueImage'] as String? ?? heroFact['image'] as String?;
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: SizedBox(
                height: 238,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    heroImage == null
                        ? const ColoredBox(
                            color: Color(0xffe9f3ee),
                            child: Icon(
                              Icons.location_city_outlined,
                              size: 54,
                              color: green,
                            ),
                          )
                        : Image.asset(
                            heroImage,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => const ColoredBox(
                              color: Color(0xffe9f3ee),
                              child: Icon(
                                Icons.location_city_outlined,
                                size: 54,
                                color: green,
                              ),
                            ),
                          ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x00000000),
                            Color(0x1a000000),
                            Color(0xd9000000),
                          ],
                          stops: [0, .42, 1],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: .92),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              (p['category'] as String? ?? 'PLACE')
                                  .toUpperCase(),
                              style: const TextStyle(
                                color: green,
                                fontSize: 10,
                                letterSpacing: .8,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            p['name'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              height: 1.1,
                              fontWeight: FontWeight.w800,
                              shadows: [
                                Shadow(blurRadius: 8, color: Colors.black54),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${p['city'] ?? ''} · ${p['address']}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              height: 1.25,
                              shadows: [
                                Shadow(blurRadius: 6, color: Colors.black54),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () => toggleSaved(id),
                  icon: Icon(
                    savedIds.contains(id)
                        ? Icons.bookmark
                        : Icons.bookmark_border,
                  ),
                  label: const Text('Save'),
                ),
                OutlinedButton.icon(
                  onPressed: () => open(c, GalleryScreen(placeId: id)),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Photos'),
                ),
                OutlinedButton.icon(
                  onPressed: () => open(
                    c,
                    WriteReviewScreen(
                      venueId: id,
                      venueName: p['name'] as String,
                      submitReview: saveCommunityReview,
                    ),
                  ),
                  icon: const Icon(Icons.rate_review_outlined),
                  label: const Text('Write review'),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _ChecklistOverview(counts: counts, total: checklist.length),
            const SizedBox(height: 16),
            VenueSectionsOverview(venue: Venue.fromLegacy(p)),
            const SizedBox(height: 22),
            Text(
              text(c, 'Access details', 'رسائی کی معلومات'),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(
              '${venueProfileLabels[facilityProfileFor(p)]} · ${checklist.length} relevant checks',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(c).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            ...checklist.map((f) {
              final x = Map<String, dynamic>.from(facts[f] as Map);
              final s = x['status'] as String;
              return Card(
                child: FacilityReferenceCard(
                  facility: f,
                  status: s,
                  source: x['source'] as String,
                  date: x['date'] as String,
                  imageAsset: x['image'] as String?,
                ),
              );
            }),
            FilledButton.icon(
              onPressed: () => open(c, Report(id)),
              icon: const Icon(Icons.rate_review),
              label: Text(
                text(
                  c,
                  'Submit evidence for review',
                  'جائزے کے لیے ثبوت جمع کریں',
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}
