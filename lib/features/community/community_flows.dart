import 'package:flutter/material.dart';

import 'achievement_rules.dart';

typedef LocalRecords = List<Map<String, dynamic>> Function();

class CommunityReviewsScreen extends StatelessWidget {
  const CommunityReviewsScreen({super.key, required this.readReviews});
  final LocalRecords readReviews;
  @override
  Widget build(BuildContext context) {
    final reviews = readReviews()
        .where((r) => r['state'] == 'approved')
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Community reviews')),
      body: reviews.isEmpty
          ? const Center(child: Text('No approved reviews on this device yet.'))
          : ListView.builder(
              itemCount: reviews.length,
              itemBuilder: (context, i) {
                final review = reviews[i];
                return Card(
                  child: ListTile(
                    title: Text(review['venueName']?.toString() ?? 'Place'),
                    subtitle: Text(review['body']?.toString() ?? ''),
                  ),
                );
              },
            ),
    );
  }
}

class WriteReviewScreen extends StatefulWidget {
  const WriteReviewScreen({
    super.key,
    required this.venueId,
    required this.venueName,
    required this.submitReview,
  });
  final String venueId;
  final String venueName;
  final Future<String> Function(String venueId, String body) submitReview;
  @override
  State<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends State<WriteReviewScreen> {
  final body = TextEditingController();
  bool busy = false;
  String? error;
  String? id;
  @override
  void dispose() {
    body.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (body.text.trim().length < 20) {
      setState(() => error = 'Write at least 20 characters about your visit.');
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final submittedId = await widget.submitReview(
        widget.venueId,
        body.text.trim(),
      );
      if (mounted) setState(() => id = submittedId);
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Write a review')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(widget.venueName, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        const Text(
          'Describe your visit. Facility claims require separate evidence and review.',
        ),
        const SizedBox(height: 20),
        if (id == null) ...[
          TextField(
            controller: body,
            maxLines: 6,
            maxLength: 2000,
            decoration: const InputDecoration(labelText: 'Your experience'),
          ),
          if (error != null)
            Text(
              error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          FilledButton(
            onPressed: busy ? null : submit,
            child: const Text('Submit for review'),
          ),
        ] else ...[
          const Icon(Icons.schedule, size: 48),
          const Text('Review saved as pending on this device.'),
          SelectableText('Tracking ID: $id'),
        ],
      ],
    ),
  );
}

class ContributorActivityScreen extends StatelessWidget {
  const ContributorActivityScreen({super.key, required this.readReports});
  final LocalRecords readReports;
  @override
  Widget build(BuildContext context) {
    final approved = readReports()
        .where((r) => r['state'] == 'approved')
        .toList();
    final byAuthor = <String, int>{};
    for (final report in approved) {
      final author = report['authorId']?.toString();
      if (author != null && author.isNotEmpty) {
        byAuthor.update(author, (v) => v + 1, ifAbsent: () => 1);
      }
    }
    final ranked = byAuthor.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Scaffold(
      appBar: AppBar(title: const Text('Contributor activity')),
      body: ranked.isEmpty
          ? const Center(
              child: Text(
                'No attributed approved contributions on this device yet.',
              ),
            )
          : ListView.builder(
              itemCount: ranked.length,
              itemBuilder: (context, i) => ListTile(
                leading: CircleAvatar(child: Text('${i + 1}')),
                title: Text(ranked[i].key),
                subtitle: Text(
                  '${ranked[i].value} approved observations on this device',
                ),
              ),
            ),
    );
  }
}

class MappingAchievementsScreen extends StatelessWidget {
  const MappingAchievementsScreen({super.key, required this.readReports});
  final LocalRecords readReports;

  @override
  Widget build(BuildContext context) {
    final achievements = mappingAchievements(readReports());
    return Scaffold(
      appBar: AppBar(title: const Text('Mapping achievements')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Progress is based on approved records stored on this device. '
            'It is not a certification of any place.',
          ),
          const SizedBox(height: 16),
          for (final achievement in achievements)
            Card(
              child: ListTile(
                leading: Icon(
                  achievement.unlocked
                      ? Icons.emoji_events_outlined
                      : Icons.lock_outline,
                ),
                title: Text(achievement.title),
                subtitle: Text(achievement.description),
                trailing: Text(achievement.unlocked ? 'Earned' : 'In progress'),
              ),
            ),
        ],
      ),
    );
  }
}

class MappingProgressScreen extends StatelessWidget {
  const MappingProgressScreen({super.key, required this.readReports});
  final LocalRecords readReports;
  @override
  Widget build(BuildContext context) {
    final reports = readReports();
    final approved = reports.where((r) => r['state'] == 'approved').length;
    final pending = reports.where((r) => r['state'] == 'pending').length;
    return Scaffold(
      appBar: AppBar(title: const Text('Mapping progress')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Activity on this device',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text('$approved approved observations'),
              leading: const Icon(Icons.verified_outlined),
            ),
          ),
          Card(
            child: ListTile(
              title: Text('$pending awaiting review'),
              leading: const Icon(Icons.schedule_outlined),
            ),
          ),
          const Text(
            'Progress counts reflect stored records only. They do not certify a venue as accessible.',
          ),
        ],
      ),
    );
  }
}

class AccessibilityMappingGuideScreen extends StatelessWidget {
  const AccessibilityMappingGuideScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Accessibility mapping guide')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ListTile(
          title: Text('Observe the exact feature'),
          subtitle: Text(
            'Record what you saw at the venue, including location and date.',
          ),
        ),
        ListTile(
          title: Text('Describe usable access'),
          subtitle: Text(
            'A feature being present does not establish that every visitor can use it.',
          ),
        ),
        ListTile(
          title: Text('Attach evidence when possible'),
          subtitle: Text(
            'Show the relevant entrance, route, toilet, lift or other feature.',
          ),
        ),
        ListTile(
          title: Text('Leave uncertain checks unknown'),
          subtitle: Text(
            'Do not infer accessibility from a directory listing or a generic photo.',
          ),
        ),
      ],
    ),
  );
}
