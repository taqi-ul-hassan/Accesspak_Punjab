import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'discovery_state.dart';

typedef OpenVenue = void Function(BuildContext context, String venueId);

class CategoryBrowseScreen extends ConsumerWidget {
  const CategoryBrowseScreen({
    required this.places,
    required this.openVenue,
    super.key,
  });

  final List<Map<String, dynamic>> places;
  final OpenVenue openVenue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = <String, int>{};
    for (final place in places) {
      final category = place['category'] as String? ?? 'Other';
      categories.update(category, (count) => count + 1, ifAbsent: () => 1);
    }
    final names = categories.keys.toList()..sort();
    return Scaffold(
      appBar: AppBar(title: const Text('Explore categories')),
      body: names.isEmpty
          ? const Center(child: Text('No categories are available yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: names.length,
              itemBuilder: (context, index) {
                final name = names[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.category_outlined),
                    title: Text(name),
                    subtitle: Text('${categories[name]} places'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ref.read(discoveryProvider.notifier).setCategory(name);
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CategoryPlacesScreen(
                            places: places,
                            openVenue: openVenue,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class CategoryPlacesScreen extends ConsumerWidget {
  const CategoryPlacesScreen({
    required this.places,
    required this.openVenue,
    super.key,
  });

  final List<Map<String, dynamic>> places;
  final OpenVenue openVenue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final discovery = ref.watch(discoveryProvider);
    final results = filterDiscoveredPlaces(places, discovery);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          discovery.category == 'All' ? 'Places' : discovery.category,
        ),
      ),
      body: results.isEmpty
          ? const Center(child: Text('No places match these filters.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: results.length,
              itemBuilder: (context, index) => VenuePreviewCard(
                place: results[index],
                onOpen: () =>
                    openVenue(context, results[index]['id'] as String),
              ),
            ),
    );
  }
}

class NearbyPlacesScreen extends ConsumerWidget {
  const NearbyPlacesScreen({
    required this.places,
    required this.openVenue,
    this.latitude,
    this.longitude,
    this.onRequestLocation,
    super.key,
  });

  final List<Map<String, dynamic>> places;
  final OpenVenue openVenue;
  final double? latitude;
  final double? longitude;
  final VoidCallback? onRequestLocation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lat = latitude;
    final lon = longitude;
    if (lat == null || lon == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Nearby places')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_off_outlined, size: 44),
                const SizedBox(height: 16),
                const Text(
                  'Your location is unavailable. Search by city or enable location access.',
                ),
                if (onRequestLocation != null) ...[
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: onRequestLocation,
                    child: const Text('Use my location'),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }
    final results = filterDiscoveredPlaces(
      places,
      ref.watch(discoveryProvider),
    );
    final nearby = <({Map<String, dynamic> place, double km})>[];
    for (final place in results) {
      final placeLat = place['lat'];
      final placeLon = place['lng'];
      if (placeLat is num && placeLon is num) {
        nearby.add((
          place: place,
          km: distanceKm(lat, lon, placeLat.toDouble(), placeLon.toDouble()),
        ));
      }
    }
    nearby.sort((a, b) => a.km.compareTo(b.km));
    return Scaffold(
      appBar: AppBar(title: const Text('Nearby places')),
      body: nearby.isEmpty
          ? const Center(child: Text('No nearby places match these filters.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: nearby.length,
              itemBuilder: (context, index) {
                final item = nearby[index];
                return VenuePreviewCard(
                  place: item.place,
                  distanceKm: item.km,
                  onOpen: () => openVenue(context, item.place['id'] as String),
                );
              },
            ),
    );
  }
}

class VenuePreviewCard extends StatelessWidget {
  const VenuePreviewCard({
    required this.place,
    required this.onOpen,
    this.distanceKm,
    super.key,
  });

  final Map<String, dynamic> place;
  final VoidCallback onOpen;
  final double? distanceKm;

  @override
  Widget build(BuildContext context) {
    final facts = place['facilities'] as Map? ?? {};
    final available = facts.values
        .where(
          (value) => value is Map && value['status'] == 'Confirmed available',
        )
        .length;
    final unknown = facts.values
        .where(
          (value) => value is Map && value['status'] == 'Needs verification',
        )
        .length;
    return Card(
      child: ListTile(
        title: Text(place['name'] as String? ?? 'Unnamed place'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${place['category'] ?? 'Place'} · ${place['city'] ?? ''}'),
            Text('$available reported available · $unknown unknown'),
            if (distanceKm != null)
              Text('${distanceKm!.toStringAsFixed(1)} km away'),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onOpen,
      ),
    );
  }
}

double distanceKm(double lat1, double lon1, double lat2, double lon2) {
  const earthRadiusKm = 6371.0;
  final latDelta = (lat2 - lat1) * math.pi / 180;
  final lonDelta = (lon2 - lon1) * math.pi / 180;
  final a =
      math.pow(math.sin(latDelta / 2), 2) +
      math.cos(lat1 * math.pi / 180) *
          math.cos(lat2 * math.pi / 180) *
          math.pow(math.sin(lonDelta / 2), 2);
  return 2 * earthRadiusKm * math.atan2(math.sqrt(a), math.sqrt(1 - a));
}
