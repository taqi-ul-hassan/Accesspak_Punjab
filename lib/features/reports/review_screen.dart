part of '../../main.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key, this.review = false});
  final bool review;
  @override
  Widget build(BuildContext context) => review && !kDebugMode
      ? const Scaffold(
          body: Center(
            child: Text('Local review is unavailable in this build.'),
          ),
        )
      : ValueListenableBuilder<Box>(
          valueListenable: Db.box.listenable(),
          builder: (_, _, _) {
            final reports = Db.reports.reversed.toList();
            return PageFrame(
              title: review
                  ? 'Review centre'
                  : text(context, 'My reports', 'میری رپورٹس'),
              actions: [
                IconButton(
                  tooltip: 'Help',
                  onPressed: () => open(context, const HelpScreen()),
                  icon: const Icon(Icons.help_outline),
                ),
              ],
              children: [
                Text(
                  review
                      ? 'Review observations before publishing a facility update.'
                      : 'Track the information you contribute on this device.',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 18,
                  runSpacing: 8,
                  children: ['pending', 'approved', 'rejected']
                      .map(
                        (state) => Text(
                          '${reports.where((r) => r['state'] == state).length} ${state.toUpperCase()}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      )
                      .toList(),
                ),
                if (reports.isEmpty)
                  const EmptyPanel(
                    icon: Icons.assignment_outlined,
                    title: 'Your observations belong here',
                    body: 'Open a place and submit an observation. Your report and review status will appear here.',
                  ),
                ...reports.map(
                  (report) => Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: Icon(
                        report['state'] == 'approved'
                            ? Icons.task_alt
                            : report['state'] == 'rejected'
                            ? Icons.cancel_outlined
                            : Icons.schedule,
                        color: green,
                      ),
                      title: Text(placeName(report['placeId'] as String)),
                      subtitle: Text(
                        '${report['facility']}\n${report['state']} · ${report['date']}',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => open(
                        context,
                        ReportDetailsScreen(
                          id: report['id'] as String,
                          review: review,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
}

class ReportDetailsScreen extends StatefulWidget {
  const ReportDetailsScreen({super.key, required this.id, this.review = false});
  final String id;
  final bool review;
  @override
  State<ReportDetailsScreen> createState() => _ReportDetailsState();
}

class _ReportDetailsState extends State<ReportDetailsScreen> {
  final reason = TextEditingController();
  bool busy = false;
  @override
  void dispose() {
    reason.dispose();
    super.dispose();
  }

  Future<void> decide(bool approve) async {
    if (!kDebugMode) {
      message(context, 'Local review is unavailable in this build.');
      return;
    }
    if (!approve && reason.text.trim().isEmpty) {
      message(context, 'Enter a reason for rejection.');
      return;
    }
    setState(() => busy = true);
    try {
      final reports = Db.reports;
      final report = reports.firstWhere((r) => r['id'] == widget.id);
      if (report['state'] != 'pending') {
        throw const FormatException('This report already has a decision.');
      }
      final places = Db.places;
      if (approve) {
        final place = places.firstWhere((p) => p['id'] == report['placeId']);
        if (!checklistFor(place).contains(report['facility'])) {
          throw const FormatException(
            'This check does not apply to the selected venue type.',
          );
        }
        final facts = Map<String, dynamic>.from(place['facilities'] as Map);
        facts[report['facility'] as String] = {
          'status': report['status'],
          'source': report['source'],
          'date': report['date'],
          'notes': report['notes'],
          'photoData': report['photoData'],
          'reportId': report['id'],
        };
        place['facilities'] = facts;
      }
      report.addAll({
        'state': approve ? 'approved' : 'rejected',
        'reviewedAt': DateTime.now().toIso8601String(),
        'reviewNotes': reason.text.trim(),
      });
      await Db.box.put('snapshot', {'places': places, 'reports': reports});
      if (mounted) {
        message(
          context,
          approve
              ? 'Facility details updated.'
              : 'Report rejected with your reason.',
        );
      }
    } catch (error) {
      if (mounted) message(context, 'Could not review report. $error');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final report = Db.reports.firstWhere((r) => r['id'] == widget.id);
    return PageFrame(
      title: 'Report details',
      children: [
        Text(
          placeName(report['placeId'] as String),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report['facility'] as String,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(statusLabel(report['status'] as String?)),
                const Divider(height: 30),
                Text(report['notes'] as String),
                const SizedBox(height: 16),
                Text('Source\n${report['source']}'),
                const SizedBox(height: 12),
                Text('Observation date\n${report['date']}'),
                const SizedBox(height: 12),
                Text('Review status\n${report['state']}'),
                if (report['reviewedAt'] != null)
                  Text('Reviewed ${report['reviewedAt']}'),
                if ((report['reviewNotes'] ?? '') != '')
                  Text('Reviewer notes\n${report['reviewNotes']}'),
              ],
            ),
          ),
        ),
        if (report['photoData'] != null)
          PhotoView(data: report['photoData'] as String),
        if (kDebugMode && widget.review && report['state'] == 'pending') ...[
          const SizedBox(height: 16),
          TextField(
            controller: reason,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Review notes',
              hintText: 'Include a reason when rejecting a report.',
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: busy ? null : () => decide(true),
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('Approve and update place'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: busy ? null : () => decide(false),
            child: const Text('Reject report'),
          ),
        ],
      ],
    );
  }
}
