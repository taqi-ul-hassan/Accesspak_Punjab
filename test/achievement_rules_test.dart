import 'package:accesspak_punjab/features/community/achievement_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('only approved observations unlock local milestones', () {
    final pending = [
      for (var i = 0; i < 10; i++) {'state': 'pending', 'placeId': 'p$i'},
    ];
    expect(mappingAchievements(pending).every((a) => !a.unlocked), isTrue);

    final approved = [
      for (var i = 0; i < 5; i++) {'state': 'approved', 'placeId': 'p${i % 3}'},
      ...pending,
    ];
    expect(mappingAchievements(approved).every((a) => a.unlocked), isTrue);
  });
}
