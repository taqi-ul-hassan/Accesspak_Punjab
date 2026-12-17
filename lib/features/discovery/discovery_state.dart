import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../location/location_service.dart';

class DiscoveryState {
  const DiscoveryState({
    this.query = '',
    this.city = 'All cities',
    this.category = 'All',
    this.requiredFacilities = const {},
    this.selectedVenueId,
    this.currentLocation,
  });

  final String query;
  final String city;
  final String category;
  final Set<String> requiredFacilities;
  final String? selectedVenueId;
  final LocationFix? currentLocation;

  DiscoveryState copyWith({
    String? query,
    String? city,
    String? category,
    Set<String>? requiredFacilities,
    String? selectedVenueId,
    LocationFix? currentLocation,
    bool clearSelection = false,
  }) => DiscoveryState(
    query: query ?? this.query,
    city: city ?? this.city,
    category: category ?? this.category,
    requiredFacilities: requiredFacilities ?? this.requiredFacilities,
    selectedVenueId: clearSelection
        ? null
        : selectedVenueId ?? this.selectedVenueId,
    currentLocation: currentLocation ?? this.currentLocation,
  );
}

class DiscoveryController extends Notifier<DiscoveryState> {
  @override
  DiscoveryState build() => const DiscoveryState();

  void setQuery(String value) =>
      state = state.copyWith(query: value, clearSelection: true);

  void setCity(String value) =>
      state = state.copyWith(city: value, clearSelection: true);

  void setCategory(String value) =>
      state = state.copyWith(category: value, clearSelection: true);

  void setFacilities(Set<String> value) => state = state.copyWith(
    requiredFacilities: Set.unmodifiable(value),
    clearSelection: true,
  );

  void selectVenue(String id) => state = state.copyWith(selectedVenueId: id);

  void setCurrentLocation(LocationFix position) =>
      state = state.copyWith(currentLocation: position);
}

final discoveryProvider = NotifierProvider<DiscoveryController, DiscoveryState>(
  DiscoveryController.new,
);

List<Map<String, dynamic>> filterDiscoveredPlaces(
  List<Map<String, dynamic>> places,
  DiscoveryState discovery,
) {
  final query = discovery.query.trim().toLowerCase();
  return places.where((place) {
    final searchable =
        '${place['name']} ${place['city']} ${place['address']} ${place['division']} ${place['category']}'
            .toLowerCase();
    final facilities = place['facilities'];
    return searchable.contains(query) &&
        (discovery.city == 'All cities' || place['city'] == discovery.city) &&
        (discovery.category == 'All' ||
            place['category'] == discovery.category) &&
        discovery.requiredFacilities.every((facility) {
          if (facilities is! Map) return false;
          final observation = facilities[facility];
          return observation is Map &&
              observation['status'] == 'Confirmed available';
        });
  }).toList();
}
