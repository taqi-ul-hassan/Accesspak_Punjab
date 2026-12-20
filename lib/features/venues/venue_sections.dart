import 'package:flutter/material.dart';

import '../directory/domain/venue.dart';

enum VenueSection {
  entrance('Entrances', Icons.meeting_room_outlined),
  indoor('Indoor routes', Icons.route_outlined),
  washroom('Washrooms', Icons.wc_outlined),
  parking('Parking and transport', Icons.local_parking_outlined),
  sensory('Sensory and communication', Icons.hearing_outlined);

  const VenueSection(this.title, this.icon);
  final String title;
  final IconData icon;
}

VenueSection sectionForFeature(String feature) {
  final name = feature.toLowerCase();
  if (name.contains('toilet') || name.contains('washroom')) {
    return VenueSection.washroom;
  }
  if (name.contains('parking') ||
      name.contains('drop-off') ||
      name.contains('boarding') ||
      name.contains('platform') ||
      name.contains('fare gate')) {
    return VenueSection.parking;
  }
  if (name.contains('visual') ||
      name.contains('audio') ||
      name.contains('tactile') ||
      name.contains('announcement') ||
      name.contains('information') ||
      name.contains('learning materials')) {
    return VenueSection.sensory;
  }
  if (name.contains('entrance') || name == 'ramp') {
    return VenueSection.entrance;
  }
  return VenueSection.indoor;
}

/// Opens a venue-specific assessment section using only recorded observations.
class VenueSectionScreen extends StatelessWidget {
  const VenueSectionScreen({
    required this.venue,
    required this.section,
    super.key,
  });

  final Venue venue;
  final VenueSection section;

  @override
  Widget build(BuildContext context) {
    final observations = venue.assessment.features.values
        .where((value) => sectionForFeature(value.feature) == section)
        .toList(growable: false);
    return Scaffold(
      appBar: AppBar(title: Text(section.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(venue.name, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text('${venue.city.name} · ${venue.address}'),
          const SizedBox(height: 16),
          if (observations.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'No assessment has been recorded for this section.',
                ),
              ),
            ),
          for (final observation in observations)
            _ObservationCard(observation: observation),
        ],
      ),
    );
  }
}

class VenueSectionsOverview extends StatelessWidget {
  const VenueSectionsOverview({required this.venue, super.key});
  final Venue venue;

  @override
  Widget build(BuildContext context) {
    final counts = {for (final section in VenueSection.values) section: 0};
    for (final observation in venue.assessment.features.values) {
      final section = sectionForFeature(observation.feature);
      counts[section] = counts[section]! + 1;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final section in VenueSection.values)
          if (counts[section]! > 0)
            Card(
              child: ListTile(
                leading: Icon(section.icon),
                title: Text(section.title),
                subtitle: Text('${counts[section]} recorded checks'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        VenueSectionScreen(venue: venue, section: section),
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

class _ObservationCard extends StatelessWidget {
  const _ObservationCard({required this.observation});
  final FeatureObservation observation;

  @override
  Widget build(BuildContext context) {
    final (label, icon, color) = switch (observation.availability) {
      Availability.available => (
        observation.verification == Verification.verified
            ? 'Available'
            : 'Reported available',
        Icons.check_circle_outline,
        Colors.green.shade700,
      ),
      Availability.unavailable => (
        observation.verification == Verification.verified
            ? 'Unavailable'
            : 'Reported unavailable',
        Icons.cancel_outlined,
        Colors.red.shade700,
      ),
      Availability.notApplicable => (
        'Not applicable',
        Icons.remove_circle_outline,
        Colors.blueGrey,
      ),
      Availability.unknown => (
        'Unverified',
        Icons.help_outline,
        Colors.orange.shade800,
      ),
    };
    final evidence = switch (observation.verification) {
      Verification.verified => 'Verified observation',
      Verification.submitted => 'Submitted; awaiting review',
      Verification.scenario => 'Sample scenario; not evidence',
      Verification.unknown => 'Evidence not confirmed',
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              observation.feature,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(label, style: TextStyle(color: color)),
              ],
            ),
            const SizedBox(height: 4),
            Text(evidence),
            if (observation.observedOn != null)
              Text(
                'Recorded ${observation.observedOn!.year}-${observation.observedOn!.month.toString().padLeft(2, '0')}-${observation.observedOn!.day.toString().padLeft(2, '0')}',
              ),
          ],
        ),
      ),
    );
  }
}
