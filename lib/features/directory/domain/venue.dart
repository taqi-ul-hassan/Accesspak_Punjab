/// Typed directory records. The legacy Hive map is preserved during migration.
enum Availability { available, unavailable, unknown, notApplicable }

enum Verification { verified, submitted, unknown, scenario }

class City {
  const City(this.name);
  final String name;
}

class VenueCategory {
  const VenueCategory(this.name);
  final String name;
}

class EvidencePhoto {
  const EvidencePhoto({
    required this.path,
    this.source,
    this.isVenuePhoto = false,
  });
  final String path;
  final String? source;
  final bool isVenuePhoto;
}

class FeatureObservation {
  const FeatureObservation({
    required this.feature,
    required this.availability,
    required this.verification,
    this.source,
    this.observedOn,
    this.reportId,
    this.referencePhoto,
  });

  final String feature;
  final Availability availability;
  final Verification verification;
  final String? source;
  final DateTime? observedOn;
  final String? reportId;

  /// A reference photo illustrates the feature; it is not venue evidence.
  final EvidencePhoto? referencePhoto;

  factory FeatureObservation.fromLegacy(String feature, Map record) {
    final source = record['source']?.toString();
    final scenario =
        record['sampleScenario'] == true ||
        (source?.toLowerCase().contains('sample scenario') ?? false) ||
        (source?.startsWith('PRIVATE DEMO SIMULATION:') ?? false);
    final status = record['status']?.toString();
    final availability = scenario
        ? Availability.unknown
        : switch (status) {
            'Confirmed available' => Availability.available,
            'Confirmed unavailable' => Availability.unavailable,
            'Not applicable' => Availability.notApplicable,
            _ => Availability.unknown,
          };
    // A status label alone never establishes verification.
    final verification = scenario
        ? Verification.scenario
        : record['reportId'] != null ||
              (source?.toLowerCase().contains('on-site verification') ??
                  false) ||
              (source?.toLowerCase().contains('field inspection') ?? false)
        ? Verification.verified
        : Verification.unknown;
    return FeatureObservation(
      feature: feature,
      availability: availability,
      verification: verification,
      source: source,
      observedOn: DateTime.tryParse(record['date']?.toString() ?? ''),
      reportId: record['reportId']?.toString(),
      referencePhoto: record['image'] is String
          ? EvidencePhoto(
              path: record['image'] as String,
              source: record['imageSource']?.toString(),
            )
          : null,
    );
  }
}

class AccessibilityAssessment {
  const AccessibilityAssessment({required this.features});
  final Map<String, FeatureObservation> features;
}

class Venue {
  const Venue({
    required this.id,
    required this.name,
    required this.category,
    required this.city,
    required this.address,
    required this.assessment,
    this.latitude,
    this.longitude,
    this.identityPhoto,
    this.directorySource,
  });

  final String id;
  final String name;
  final VenueCategory category;
  final City city;
  final String address;
  final double? latitude;
  final double? longitude;
  final EvidencePhoto? identityPhoto;
  final String? directorySource;
  final AccessibilityAssessment assessment;

  factory Venue.fromLegacy(Map record) {
    final rawFacilities = record['facilities'];
    final features = <String, FeatureObservation>{};
    if (rawFacilities is Map) {
      for (final entry in rawFacilities.entries) {
        if (entry.value is Map) {
          final name = entry.key.toString();
          features[name] = FeatureObservation.fromLegacy(
            name,
            entry.value as Map,
          );
        }
      }
    }
    final image = record['image'];
    return Venue(
      id: record['id']?.toString() ?? '',
      name: record['name']?.toString() ?? '',
      category: VenueCategory(record['category']?.toString() ?? 'Other'),
      city: City(record['city']?.toString() ?? ''),
      address: record['address']?.toString() ?? '',
      latitude: (record['lat'] as num?)?.toDouble(),
      longitude: (record['lng'] as num?)?.toDouble(),
      identityPhoto: image is String
          ? EvidencePhoto(path: image, isVenuePhoto: true)
          : null,
      directorySource: record['source']?.toString(),
      assessment: AccessibilityAssessment(features: Map.unmodifiable(features)),
    );
  }
}
