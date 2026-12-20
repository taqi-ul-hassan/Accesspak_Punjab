part of '../../main.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final approved = Db.reports.where((r) => r['state'] == 'approved').toList();
    return PageFrame(
      title: text(context, 'Community', 'برادری'),
      children: [
        Text(
          'Local mapping activity',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text('${approved.length} approved observations on this device'),
        const SizedBox(height: 16),
        if (approved.isEmpty)
          const EmptyPanel(
            icon: Icons.people_outline,
            title: 'No approved observations yet',
            body: 'Approved local reports will appear here.',
          )
        else
          ...approved.reversed
              .take(20)
              .map(
                (report) => Card(
                  child: ListTile(
                    title: Text(placeName(report['placeId'] as String)),
                    subtitle: Text('${report['facility']} · ${report['date']}'),
                    trailing: const Icon(Icons.check_circle_outline),
                    onTap: () => open(
                      context,
                      ReportDetailsScreen(id: report['id'] as String),
                    ),
                  ),
                ),
              ),
        ListTile(
          leading: const Icon(Icons.menu_book_outlined),
          title: const Text('Community reviews'),
          onTap: () => open(
            context,
            CommunityReviewsScreen(readReviews: readLocalReviews),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.leaderboard_outlined),
          title: const Text('Contributor activity'),
          onTap: () => open(
            context,
            ContributorActivityScreen(readReports: () => Db.reports),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.emoji_events_outlined),
          title: const Text('Mapping achievements'),
          onTap: () => open(
            context,
            MappingAchievementsScreen(readReports: () => Db.reports),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.insights_outlined),
          title: const Text('Mapping progress'),
          onTap: () => open(
            context,
            MappingProgressScreen(readReports: () => Db.reports),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.menu_book_outlined),
          title: const Text('Accessibility mapping guide'),
          onTap: () => open(context, const AccessibilityMappingGuideScreen()),
        ),
      ],
    );
  }
}
