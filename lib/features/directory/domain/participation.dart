import 'venue.dart';

enum SubmissionState { draft, pending, approved, rejected }

enum AppRole { guest, contributor, reviewer, administrator, business }

class AccessibilityPreferences {
  const AccessibilityPreferences({
    this.requiredFeatures = const {},
    this.preferredCity,
    this.useUrdu = false,
    this.textScale = 1,
  }) : assert(textScale > 0);

  final Set<String> requiredFeatures;
  final String? preferredCity;
  final bool useUrdu;
  final double textScale;
}

class UserProfile {
  const UserProfile({
    required this.id,
    required this.displayName,
    required this.role,
    this.preferences = const AccessibilityPreferences(),
  });

  final String id;
  final String displayName;
  final AppRole role;
  final AccessibilityPreferences preferences;
}

class Contribution {
  const Contribution({
    required this.id,
    required this.venueId,
    required this.authorId,
    required this.state,
    required this.createdAt,
  });

  final String id;
  final String venueId;
  final String authorId;
  final SubmissionState state;
  final DateTime createdAt;
}

class Report {
  const Report({
    required this.id,
    required this.venueId,
    required this.feature,
    required this.observation,
    required this.state,
    this.authorId,
    this.notes,
  });

  final String id;
  final String venueId;
  final String feature;
  final FeatureObservation observation;
  final SubmissionState state;
  final String? authorId;
  final String? notes;

  factory Report.fromLegacy(Map record) {
    final id = record['id']?.toString() ?? '';
    final venueId = record['placeId']?.toString() ?? '';
    final feature = record['facility']?.toString() ?? '';
    if (id.isEmpty || venueId.isEmpty || feature.isEmpty) {
      throw const FormatException(
        'Report ID, venue ID and feature are required',
      );
    }
    final state = switch (record['state']?.toString()) {
      'approved' => SubmissionState.approved,
      'rejected' => SubmissionState.rejected,
      'draft' => SubmissionState.draft,
      _ => SubmissionState.pending,
    };
    // Submitted status is not approved venue evidence until moderation completes.
    final observation = FeatureObservation.fromLegacy(feature, record);
    return Report(
      id: id,
      venueId: venueId,
      feature: feature,
      observation: FeatureObservation(
        feature: feature,
        availability: observation.availability,
        verification:
            state == SubmissionState.approved &&
                observation.verification != Verification.scenario
            ? Verification.verified
            : observation.verification == Verification.scenario
            ? Verification.scenario
            : Verification.submitted,
        source: observation.source,
        observedOn: observation.observedOn,
        reportId: id,
        referencePhoto: observation.referencePhoto,
      ),
      state: state,
      authorId: record['authorId']?.toString(),
      notes: record['notes']?.toString(),
    );
  }
}

class Review {
  const Review({
    required this.id,
    required this.venueId,
    required this.authorId,
    required this.body,
    required this.state,
    required this.createdAt,
  });

  final String id;
  final String venueId;
  final String authorId;
  final String body;
  final SubmissionState state;
  final DateTime createdAt;
}

class BusinessClaim {
  const BusinessClaim({
    required this.id,
    required this.venueId,
    required this.requesterId,
    required this.state,
    required this.createdAt,
  });

  final String id;
  final String venueId;
  final String requesterId;
  final SubmissionState state;
  final DateTime createdAt;
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.createdAt,
    this.readAt,
  });

  final String id;
  final String userId;
  final String title;
  final String body;
  final DateTime createdAt;
  final DateTime? readAt;
}
