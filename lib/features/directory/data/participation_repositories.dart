import '../domain/participation.dart';
import '../domain/venue.dart';

abstract interface class SavedPlacesRepository {
  Future<Set<String>> savedVenueIds(String userId);
  Future<void> setSaved(String userId, String venueId, {required bool saved});
}

abstract interface class AssessmentRepository {
  Future<AccessibilityAssessment?> forVenue(String venueId);
}

abstract interface class ReportRepository {
  Future<List<Report>> forVenue(String venueId);
  Future<List<Report>> byAuthor(String authorId);
  Future<void> submit(Report report);
}

abstract interface class ReviewRepository {
  Future<List<Review>> forVenue(String venueId);
  Future<void> submit(Review review);
}

abstract interface class UserRepository {
  Future<UserProfile?> findUser(String userId);
  Future<void> savePreferences(String userId, AccessibilityPreferences value);
}
