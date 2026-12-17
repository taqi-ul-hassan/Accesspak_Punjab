import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:hive/hive.dart';

import '../domain/checklists.dart';
import '../domain/observation.dart';

class Db {
  static late Box box;
  static Future<void> start() async {
    box = await Hive.openBox('accesspak');
    final bundledSeeds = (jsonDecode(
      await rootBundle.loadString('assets/accesspak_places_seed_v3.json'),
    ) as List).map((x) => Map<String, dynamic>.from(x as Map)).toList();
    if (!box.containsKey('places')) await box.put('places', bundledSeeds);
    if (!box.containsKey('reports')) await box.put('reports', []);
    if (!box.containsKey('snapshot')) {
      await box.put('snapshot', {
        'places': box.get('places'),
        'reports': box.get('reports'),
      });
    }
    final snapshot = Map<String, dynamic>.from(box.get('snapshot') as Map);
    final currentPlaces = List<Map<String, dynamic>>.from(
      ((snapshot['places'] as List?) ?? const []).map(
        (x) => Map<String, dynamic>.from(x as Map),
      ),
    );
    String normalizedName(String? name) => (name ?? '')
        .toLowerCase()
        .replaceFirst(RegExp(r'^(govt\.?|government)\s+'), '');
    for (final seed in bundledSeeds) {
      final match = currentPlaces.indexWhere(
        (place) =>
            place['id'] == seed['id'] ||
            normalizedName(place['name'] as String?) ==
                normalizedName(seed['name'] as String?),
      );
      if (match == -1) {
        currentPlaces.add(seed);
      } else {
        final existing = currentPlaces[match];
        final currentFacilities = Map<String, dynamic>.from(
          (existing['facilities'] as Map?) ?? const {},
        );
        final seedFacilities = Map<String, dynamic>.from(
          seed['facilities'] as Map,
        );
        final profile = facilityProfileFor(seed);
        for (final entry in seedFacilities.entries) {
          final current = currentFacilities[entry.key];
          final seedFact = Map<String, dynamic>.from(entry.value as Map);
          final currentSource = current is Map
              ? current['source'] as String?
              : null;
          if (current == null ||
              currentSource == null ||
              currentSource.startsWith(
                'No place-specific accessibility evidence',
              ) ||
              currentSource.startsWith(
                'No reliable place-specific accessibility evidence',
              ) ||
              currentSource.startsWith('PRIVATE DEMO SIMULATION:')) {
            final legacyName = legacyFacilityAliases[profile]?[entry.key];
            final legacyFact = legacyName == null
                ? null
                : currentFacilities[legacyName];
            final legacySource = legacyFact is Map
                ? legacyFact['source'] as String?
                : null;
            final canMigrateLegacyFact =
                current == null &&
                legacyFact is Map &&
                legacySource != null &&
                !legacySource.startsWith('No place-specific accessibility');
            currentFacilities[entry.key] = canMigrateLegacyFact
                ? Map<String, dynamic>.from(legacyFact)
                : seedFact;
          } else if (current is Map) {
            currentFacilities[entry.key] = {
              ...Map<String, dynamic>.from(current),
              'image': seedFact['image'],
              'imageSource': seedFact['imageSource'],
            };
          }
        }
        currentPlaces[match] = {
          ...existing,
          ...seed,
          'id': existing['id'],
          'facilities': currentFacilities,
        };
      }
    }
    for (final place in currentPlaces) {
      final facts = Map<String, dynamic>.from(place['facilities'] as Map);
      place['facilities'] = facts.map(
        (key, value) =>
            MapEntry(key, FacilityObservation.forDirectory(value as Map)),
      );
    }
    snapshot['places'] = currentPlaces;
    await box.put('places', currentPlaces);
    await box.put('snapshot', snapshot);
  }

  static List<Map<String, dynamic>> read(String key) =>
      List<Map<String, dynamic>>.from(
        ((box.get('snapshot') as Map)[key] as List).map(
          (x) => Map<String, dynamic>.from(x as Map),
        ),
      );
  static List<Map<String, dynamic>> get places => read('places');
  static List<Map<String, dynamic>> get reports => read('reports');
  static Future<void> save(String key, List<Map<String, dynamic>> value) =>
      box.put('snapshot', {
        ...Map<String, dynamic>.from(box.get('snapshot') as Map),
        key: value,
      });
}
