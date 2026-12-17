import 'package:accesspak_punjab/features/business/business_workflow.dart';
import 'package:accesspak_punjab/features/business/firestore_business_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('unknown cloud submission state remains pending', () {
    expect(
      businessStatusFromData('approved'),
      BusinessSubmissionStatus.approved,
    );
    expect(
      businessStatusFromData('rejected'),
      BusinessSubmissionStatus.rejected,
    );
    expect(
      businessStatusFromData('untrusted'),
      BusinessSubmissionStatus.pending,
    );
    expect(businessStatusFromData(null), BusinessSubmissionStatus.pending);
  });
}
