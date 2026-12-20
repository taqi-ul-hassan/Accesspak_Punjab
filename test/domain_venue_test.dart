import 'package:flutter_test/flutter_test.dart';
import 'package:accesspak_punjab/features/directory/data/venue_repository.dart';
import 'package:accesspak_punjab/features/directory/domain/venue.dart';
import 'package:accesspak_punjab/features/directory/domain/participation.dart';

void main() {
  test('scenario remains unknown even when legacy status says unavailable', () {
    final venue = Venue.fromLegacy({
      'id': 'same-id',
      'name': 'Example',
      'facilities': {
        'Lift': {
          'status': 'Confirmed unavailable',
          'sampleScenario': true,
          'source': 'User-requested sample scenario',
          'image': 'reference.jpg',
        },
      },
    });
    final lift = venue.assessment.features['Lift']!;
    expect(venue.id, 'same-id');
    expect(lift.availability, Availability.unknown);
    expect(lift.verification, Verification.scenario);
    expect(lift.referencePhoto?.isVenuePhoto, false);
  });

  test('local repository reads legacy IDs without changing records', () async {
    final records = <Map<String, dynamic>>[
      {'id': 'legacy-01', 'name': 'One', 'facilities': <String, dynamic>{}},
    ];
    final repository = LocalVenueRepository(() => records);
    expect((await repository.findVenue('legacy-01'))?.name, 'One');
    expect(await repository.findVenue('missing'), isNull);
    expect((await repository.listVenues()).single.id, 'legacy-01');
    expect(records.single['id'], 'legacy-01');
  });

  test('pending legacy report is submitted evidence, not verified', () {
    final report = Report.fromLegacy({
      'id': 'r1',
      'placeId': 'v1',
      'facility': 'Ramp',
      'status': 'Confirmed available',
      'source': 'Field inspection',
      'state': 'pending',
    });
    expect(report.observation.availability, Availability.available);
    expect(report.observation.verification, Verification.submitted);
    expect(report.state, SubmissionState.pending);
  });

  test('legacy source words and report ID cannot assert verification', () {
    final venue = Venue.fromLegacy({
      'id': 'v1',
      'name': 'Example',
      'facilities': {
        'Ramp': {
          'status': 'Confirmed available',
          'source': 'on-site verification',
          'reportId': 'locally-approved',
        },
      },
    });
    expect(
      venue.assessment.features['Ramp']!.verification,
      Verification.unknown,
    );
    final report = Report.fromLegacy({
      'id': 'locally-approved',
      'placeId': 'v1',
      'facility': 'Ramp',
      'state': 'approved',
      'status': 'Confirmed available',
      'source': 'on-site verification',
    });
    expect(report.observation.verification, Verification.unknown);
  });

  test('legacy report requires IDs and feature', () {
    expect(
      () => Report.fromLegacy({'id': 'r1', 'placeId': 'v1'}),
      throwsFormatException,
    );
  });
}
