part of '../../main.dart';

class PhotoView extends StatelessWidget {
  const PhotoView({super.key, required this.data});
  final String data;
  @override
  Widget build(BuildContext context) {
    try {
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: InteractiveViewer(
          child: Image.memory(
            base64Decode(data),
            fit: BoxFit.contain,
            errorBuilder: (_, _, _) => const Text('Photo unavailable.'),
          ),
        ),
      );
    } catch (_) {
      return const Text('Photo unavailable.');
    }
  }
}

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key, required this.placeId});
  final String placeId;
  @override
  Widget build(BuildContext context) {
    final place = Db.places.firstWhere((p) => p['id'] == placeId);
    final placeFacilities = Map<String, dynamic>.from(
      (place['facilities'] as Map?) ?? const {},
    );
    final photos = Db.reports
        .where(
          (r) =>
              r['placeId'] == placeId &&
              r['state'] == 'approved' &&
              r['photoData'] != null,
        )
        .toList();
    return PageFrame(
      title: 'Facility photos',
      children: [
        Text(
          placeName(placeId),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const Text(
          'Reference photos illustrate facility types and are not photos of this location.',
        ),
        ...checklistFor(place).map((facility) {
          final detail = Map<String, dynamic>.from(
            (placeFacilities[facility] as Map?) ?? const {},
          );
          return FacilityReferenceCard(
            facility: facility,
            status: detail['status'] as String? ?? 'Needs verification',
            source: detail['source'] as String? ?? 'No verification recorded',
            date: detail['date'] as String? ?? '',
            imageAsset: detail['image'] as String?,
          );
        }),
        if (photos.isEmpty)
          const EmptyPanel(
            icon: Icons.photo_library_outlined,
            title: 'No place-specific photos yet',
            body:
                'Approved observation photos will appear here when available.',
          ),
        ...photos.map(
          (p) => Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PhotoView(data: p['photoData'] as String),
                const SizedBox(height: 8),
                Text(
                  '${p['facility']} · ${p['date']}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(p['notes'] as String),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
