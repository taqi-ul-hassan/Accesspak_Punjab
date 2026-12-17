import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:accesspak_punjab/features/community/local_community_repository.dart';

void main() {
  late Box box;
  late LocalCommunityRepository repo;

  setUpAll(() async {
    box = await Hive.openBox('community_repo_test', bytes: Uint8List(0));
    repo = LocalCommunityRepository(box);
  });
  tearDownAll(() async => box.close());
  setUp(() async => box.clear());

  test('new review stays pending and cannot appear as a decision', () async {
    final id = await repo.submitReview(
      'venue-1',
      'Test venue',
      'The front entrance was easy to locate.',
    );
    expect(id, startsWith('review-'));
    expect(repo.reviews.single['state'], 'pending');
    expect(repo.decisionUpdates([]), isEmpty);
    expect(
      () => repo.submitReview('venue-1', 'Test venue', 'too short'),
      throwsFormatException,
    );
  });

  test('profile fields validate and persist in local box', () async {
    await repo.saveDisplayName('  Ayesha  ');
    await repo.savePreferredFeatures({'Ramp'}, {'Ramp', 'Lift'});
    expect(repo.displayName, 'Ayesha');
    expect(repo.preferredFeatures, {'Ramp'});
    expect(
      () => repo.savePreferredFeatures({'Unknown'}, {'Ramp'}),
      throwsFormatException,
    );
  });
}
