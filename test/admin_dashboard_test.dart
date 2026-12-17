import 'package:accesspak_punjab/features/admin/admin_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Repository implements AdminRepository {
  _Repository({this.allowed = true});
  final bool allowed;
  String? decidedId;
  String? auditReason;
  int loadCount = 0;

  @override
  Future<bool> isAuthorized() async => allowed;

  @override
  Future<AdminSnapshot> loadSnapshot() async {
    loadCount++;
    return AdminSnapshot(
      users: const [AdminUserRecord('u1', 'Mapper', 'contributor')],
      venues: const [AdminVenueRecord('v1', 'Library', 'Sahiwal')],
      assessments: [
        AdminQueueRecord(
          id: 'r1',
          title: 'Ramp observation',
          detail: 'Submitted evidence awaits review',
          submittedAt: DateTime(2026, 12, 18),
        ),
      ],
    );
  }

  @override
  Future<void> decideAssessment(
    String id,
    AdminDecision decision,
    String reason,
  ) async {
    decidedId = id;
    auditReason = reason;
  }

  @override
  Future<void> decideBusinessClaim(
    String id,
    AdminDecision decision,
    String reason,
  ) async {}

  @override
  Future<void> resolveReportedContent(String id, String reason) async {}
}

void main() {
  testWidgets('denied account sees no administration data', (tester) async {
    final repository = _Repository(allowed: false);
    await tester.pumpWidget(
      MaterialApp(home: AdminDashboard(repository: repository)),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Administration is unavailable for this account.'),
      findsOneWidget,
    );
    expect(find.text('Manage users'), findsNothing);
    expect(repository.loadCount, 0);
  });

  testWidgets('dashboard uses repository counts and requires audit reason', (
    tester,
  ) async {
    final repository = _Repository();
    await tester.pumpWidget(
      MaterialApp(home: AdminDashboard(repository: repository)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Manage users'), findsOneWidget);
    expect(find.text('1 records'), findsNWidgets(3));
    await tester.tap(find.text('Verify assessments'));
    await tester.pumpAndSettle();
    expect(find.text('Ramp observation'), findsOneWidget);
    await tester.tap(find.text('Approve decision'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Reviewed source and notes');
    await tester.tap(find.text('Record decision'));
    await tester.pumpAndSettle();
    expect(repository.decidedId, 'r1');
    expect(repository.auditReason, 'Reviewed source and notes');
  });
}
