import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:accesspak_punjab/features/contribute/contribution_journey.dart';

void main() {
  testWidgets('venue journey validates and submits as pending review', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    VenueContributionDraft? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: VenueContributionJourney(
          initialLocation: const LatLng(30.67, 73.10),
          onSubmit: (draft) async {
            saved = draft;
            return 'pending-123';
          },
        ),
      ),
    );
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(find.text('Venue information'), findsWidgets);
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(find.text('Please complete this field.'), findsWidgets);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Venue name'),
      'Test clinic',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'City'),
      'Sahiwal',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Street address'),
      'Main Road',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Location source'),
      'Field visit',
    );
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(find.text('Accessibility survey'), findsWidgets);
    await tester.ensureVisible(find.text('Available').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Available').first);
    await tester.pump();
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(find.text('Evidence photo'), findsWidgets);
    await tester.tap(find.text('Continue'));
    await tester.pump();
    expect(find.text('Review submission'), findsWidgets);
    await tester.tap(find.text('Submit for review'));
    await tester.pump();
    expect(saved?.name, 'Test clinic');
    expect(saved?.observations.values, contains('available'));
    expect(find.text('Tracking ID: pending-123'), findsOneWidget);
  });
}
