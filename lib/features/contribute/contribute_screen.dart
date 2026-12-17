part of '../../main.dart';

class ContributeScreen extends StatelessWidget {
  const ContributeScreen({super.key});

  @override
  Widget build(BuildContext context) => PageFrame(
    title: text(context, 'Contribute', 'حصہ ڈالیں'),
    children: [
      Text(
        'Improve accessibility information',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 8),
      const Text('Add a place or submit an observation for review.'),
      const SizedBox(height: 16),
      Card(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.add_location_alt_outlined),
              title: const Text('Submit a place for review'),
              subtitle: const Text(
                'Pin the location, assess relevant features, and attach evidence',
              ),
              onTap: () => open(
                context,
                VenueContributionJourney(onSubmit: saveVenueContribution),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.edit_location_alt_outlined),
              title: const Text('Quick local place entry'),
              onTap: () => open(context, const AddPlaceScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.article_outlined),
              title: const Text('My reports'),
              subtitle: Text('${Db.reports.length} reports on this device'),
              onTap: () => open(context, const ReportsScreen()),
            ),
            if (kDebugMode)
              ListTile(
                leading: const Icon(Icons.fact_check_outlined),
                title: const Text('Local review centre'),
                subtitle: const Text(
                  'Development only · decisions stay on this device',
                ),
                onTap: () => open(context, const ReportsScreen(review: true)),
              ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      Text(
        'Place submissions on this device',
        style: Theme.of(context).textTheme.titleMedium,
      ),
      for (final item in (Db.box.get(
        'venueContributions',
        defaultValue: [],
      ) as List).reversed)
        Card(
          child: ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: Text((item as Map)['name'] as String? ?? 'Place submission'),
            subtitle: Text('${item['city'] ?? ''} · Pending review'),
          ),
        ),
    ],
  );
}
