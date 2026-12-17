import '../domain/venue.dart';

abstract interface class VenueRepository {
  Future<List<Venue>> listVenues();
  Future<Venue?> findVenue(String id);
}

/// An adapter for the existing Hive snapshot reader. It does not mutate data.
class LocalVenueRepository implements VenueRepository {
  const LocalVenueRepository(this.readLegacyPlaces);

  final List<Map<String, dynamic>> Function() readLegacyPlaces;

  @override
  Future<List<Venue>> listVenues() async =>
      readLegacyPlaces().map(Venue.fromLegacy).toList(growable: false);

  @override
  Future<Venue?> findVenue(String id) async {
    for (final record in readLegacyPlaces()) {
      if (record['id'] == id) return Venue.fromLegacy(record);
    }
    return null;
  }
}
