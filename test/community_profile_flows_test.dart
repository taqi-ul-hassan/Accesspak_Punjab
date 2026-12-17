import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:accesspak_punjab/features/community/community_flows.dart';
import 'package:accesspak_punjab/features/profile/profile_flows.dart';

void main() {
  testWidgets(
    'review requires a description and stays pending after submission',
    (tester) async {
      String? submitted;
      await tester.pumpWidget(
        MaterialApp(
          home: WriteReviewScreen(
            venueId: 'venue-1',
            venueName: 'Test place',
            submitReview: (id, body) async {
              submitted = body;
              return 'review-1';
            },
          ),
        ),
      );
      await tester.tap(find.text('Submit for review'));
      await tester.pump();
      expect(find.textContaining('at least 20'), findsOneWidget);
      await tester.enterText(
        find.byType(TextField),
        'The entrance was easy to locate.',
      );
      await tester.tap(find.text('Submit for review'));
      await tester.pump();
      expect(submitted, 'The entrance was easy to locate.');
      expect(find.textContaining('pending on this device'), findsOneWidget);
    },
  );

  testWidgets('notifications derive only from recorded decisions', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: LocalNotificationsScreen(
          readReports: () => [
            {'state': 'pending'},
            {'state': 'approved', 'reviewNotes': 'Checked evidence'},
          ],
          readReviews: () => [],
        ),
      ),
    );
    expect(find.text('Submission approved'), findsOneWidget);
    expect(find.text('Submission pending'), findsNothing);
  });
}
