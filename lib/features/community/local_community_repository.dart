import 'package:hive/hive.dart';

/// Device-local participation storage. A submitted review is never published
/// until a separate moderation decision changes its state to approved.
class LocalCommunityRepository {
  const LocalCommunityRepository(this.box);
  final Box box;

  List<Map<String, dynamic>> get reviews =>
      ((box.get('communityReviews', defaultValue: []) as List))
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList(growable: false);

  Future<String> submitReview(
    String venueId,
    String venueName,
    String body,
  ) async {
    final cleanVenueId = venueId.trim();
    final cleanName = venueName.trim();
    final cleanBody = body.trim();
    if (cleanVenueId.isEmpty || cleanName.isEmpty) {
      throw const FormatException('Choose a valid place.');
    }
    if (cleanBody.length < 20 || cleanBody.length > 2000) {
      throw const FormatException('Review must be 20 to 2000 characters.');
    }
    final id = 'review-${DateTime.now().microsecondsSinceEpoch}';
    final next = [
      ...reviews,
      {
        'id': id,
        'venueId': cleanVenueId,
        'venueName': cleanName,
        'body': cleanBody,
        'state': 'pending',
        'createdAt': DateTime.now().toUtc().toIso8601String(),
      },
    ];
    await box.put('communityReviews', next);
    return id;
  }

  String get displayName =>
      (box.get('localDisplayName', defaultValue: '') as String).trim();

  Future<void> saveDisplayName(String value) async {
    final name = value.trim();
    if (name.isEmpty || name.length > 100) {
      throw const FormatException('Name must be 1 to 100 characters.');
    }
    await box.put('localDisplayName', name);
  }

  Set<String> get preferredFeatures =>
      (box.get('preferredFeatures', defaultValue: <String>[]) as List)
          .whereType<String>()
          .toSet();

  Future<void> savePreferredFeatures(
    Set<String> value,
    Set<String> availableFeatures,
  ) async {
    if (!availableFeatures.containsAll(value)) {
      throw const FormatException('Unknown accessibility feature.');
    }
    final sorted = value.toList()..sort();
    await box.put('preferredFeatures', sorted);
  }

  /// Local notifications reflect actual stored review decisions and reports.
  List<Map<String, dynamic>> decisionUpdates(
    List<Map<String, dynamic>> reports,
  ) => [...reviews, ...reports]
      .where(
        (record) =>
            record['state'] == 'approved' || record['state'] == 'rejected',
      )
      .toList(growable: false);
}
