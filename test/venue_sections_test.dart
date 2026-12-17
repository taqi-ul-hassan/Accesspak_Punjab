import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:accesspak_punjab/features/directory/domain/venue.dart';
import 'package:accesspak_punjab/features/venues/venue_sections.dart';

void main() {
  test('classifies relevant checks by section', () {
    expect(sectionForFeature('Accessible toilet'), VenueSection.washroom);
    expect(sectionForFeature('Lift'), VenueSection.indoor);
    expect(sectionForFeature('Accessible parking'), VenueSection.parking);
    expect(
      sectionForFeature('Visual alerts and wayfinding'),
      VenueSection.sensory,
    );
    expect(sectionForFeature('Step-free entrance'), VenueSection.entrance);
  });

  testWidgets('shows unknown sample status distinctly', (tester) async {
    final venue = Venue.fromLegacy({
      'id': 'v1',
      'name': 'Example venue',
      'city': 'Sahiwal',
      'facilities': {
        'Accessible toilet': {
          'status': 'Confirmed unavailable',
          'sampleScenario': true,
        },
      },
    });
    await tester.pumpWidget(
      MaterialApp(
        home: VenueSectionScreen(venue: venue, section: VenueSection.washroom),
      ),
    );
    expect(find.text('Unverified'), findsOneWidget);
    expect(find.text('Sample scenario; not evidence'), findsOneWidget);
    expect(find.text('Unavailable'), findsNothing);
  });
}
