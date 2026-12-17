import 'package:accesspak_punjab/features/business/business_workflow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Repository implements BusinessWorkflowRepository {
  String? owner = 'owner-1';
  final claims = <BusinessClaimRecord>[
    const BusinessClaimRecord(
      id: 'c1',
      venueId: 'v1',
      ownerId: 'owner-1',
      status: BusinessSubmissionStatus.approved,
    ),
    const BusinessClaimRecord(
      id: 'c2',
      venueId: 'v2',
      ownerId: 'other',
      status: BusinessSubmissionStatus.approved,
    ),
  ];
  final updates = <BusinessUpdateRecord>[];

  @override
  Future<String?> currentOwnerId() async => owner;
  @override
  Future<List<BusinessClaimRecord>> claimsForCurrentOwner() async => claims;
  @override
  Future<List<BusinessUpdateRecord>> updatesForCurrentOwner() async => updates;
  @override
  Future<String> submitClaim(
    String venueId,
    String relationshipEvidence,
  ) async {
    claims.add(
      BusinessClaimRecord(
        id: 'c3',
        venueId: venueId,
        ownerId: owner!,
        status: BusinessSubmissionStatus.pending,
      ),
    );
    return 'c3';
  }

  @override
  Future<String> submitUpdate(
    String venueId,
    String feature,
    String observation,
    String notes,
  ) async {
    updates.add(
      BusinessUpdateRecord(
        id: 'u1',
        venueId: venueId,
        ownerId: owner!,
        feature: feature,
        status: BusinessSubmissionStatus.pending,
      ),
    );
    return 'u1';
  }
}

const venues = [
  BusinessVenue('v1', 'First hospital', 'Sahiwal', ['Ramp']),
  BusinessVenue('v2', 'Second hospital', 'Lahore', ['Lift']),
];

void main() {
  testWidgets('dashboard shows only current owner claims', (tester) async {
    final repository = _Repository();
    await tester.pumpWidget(
      MaterialApp(
        home: BusinessDashboardScreen(repository: repository, venues: venues),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('First hospital'), findsWidgets);
    expect(find.text('Second hospital'), findsNothing);
    expect(find.text('Approved owner claim'), findsOneWidget);
  });

  testWidgets('new venue claim remains pending after submission', (
    tester,
  ) async {
    final repository = _Repository();
    await tester.pumpWidget(
      MaterialApp(
        home: ClaimVenueScreen(repository: repository, venues: venues),
      ),
    );
    await tester.tap(find.text('Submit claim for review'));
    await tester.pump();
    expect(find.text('Select a venue'), findsOneWidget);
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Second hospital · Lahore').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).last,
      'I manage the reception team at this venue.',
    );
    await tester.tap(find.text('Submit claim for review'));
    await tester.pumpAndSettle();
    expect(repository.claims.last.status, BusinessSubmissionStatus.pending);
  });
}
