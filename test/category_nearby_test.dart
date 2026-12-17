import 'package:accesspak_punjab/features/discovery/category_nearby_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final places = <Map<String, dynamic>>[
    {
      'id': 'hospital',
      'name': 'City Hospital',
      'category': 'Hospital',
      'city': 'Sahiwal',
      'lat': 30.67,
      'lng': 73.1,
      'facilities': {
        'Ramp': {'status': 'Confirmed available'},
      },
    },
    {
      'id': 'park',
      'name': 'City Park',
      'category': 'Park',
      'city': 'Lahore',
      'lat': 31.55,
      'lng': 74.34,
      'facilities': {
        'Toilet': {'status': 'Needs verification'},
      },
    },
  ];

  testWidgets('category choice opens filtered places', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: CategoryBrowseScreen(places: places, openVenue: (_, _) {}),
        ),
      ),
    );
    await tester.tap(find.text('Hospital'));
    await tester.pumpAndSettle();
    expect(find.text('City Hospital'), findsOneWidget);
    expect(find.text('City Park'), findsNothing);
  });

  testWidgets('nearby screen explains missing location', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: NearbyPlacesScreen(places: places, openVenue: (_, _) {}),
        ),
      ),
    );
    expect(find.textContaining('location is unavailable'), findsOneWidget);
  });

  test('distance is zero for identical coordinates', () {
    expect(distanceKm(30.67, 73.1, 30.67, 73.1), closeTo(0, .0001));
  });
}
