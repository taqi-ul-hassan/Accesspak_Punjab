import 'package:flutter/material.dart';

enum AdminDecision { approve, reject }

class AdminUserRecord {
  const AdminUserRecord(this.id, this.label, this.role);
  final String id;
  final String label;
  final String role;
}

class AdminVenueRecord {
  const AdminVenueRecord(this.id, this.name, this.city);
  final String id;
  final String name;
  final String city;
}

class AdminQueueRecord {
  const AdminQueueRecord({
    required this.id,
    required this.title,
    required this.detail,
    required this.submittedAt,
  });
  final String id;
  final String title;
  final String detail;
  final DateTime submittedAt;
}

class AdminSnapshot {
  const AdminSnapshot({
    this.users = const [],
    this.venues = const [],
    this.assessments = const [],
    this.reportedContent = const [],
    this.businessClaims = const [],
  });
  final List<AdminUserRecord> users;
  final List<AdminVenueRecord> venues;
  final List<AdminQueueRecord> assessments;
  final List<AdminQueueRecord> reportedContent;
  final List<AdminQueueRecord> businessClaims;
}

/// Implementations must enforce authorization in trusted server code/rules.
/// Approving a submission here records a moderation decision only. Publishing
/// a verified venue observation requires a separate evidence-aware operation.
abstract interface class AdminRepository {
  Future<bool> isAuthorized();
  Future<AdminSnapshot> loadSnapshot();
  Future<void> decideAssessment(
    String id,
    AdminDecision decision,
    String reason,
  );
  Future<void> decideBusinessClaim(
    String id,
    AdminDecision decision,
    String reason,
  );
  Future<void> resolveReportedContent(String id, String reason);
}

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key, required this.repository});
  final AdminRepository repository;

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  late Future<bool> authorization;
  late Future<AdminSnapshot> snapshot;

  @override
  void initState() {
    super.initState();
    authorization = widget.repository.isAuthorized();
    snapshot = authorization.then(
      (allowed) =>
          allowed ? widget.repository.loadSnapshot() : const AdminSnapshot(),
    );
  }

  void refresh() => setState(() {
    authorization = widget.repository.isAuthorized();
    snapshot = authorization.then(
      (allowed) =>
          allowed ? widget.repository.loadSnapshot() : const AdminSnapshot(),
    );
  });

  @override
  Widget build(BuildContext context) => FutureBuilder<bool>(
    future: authorization,
    builder: (context, access) {
      if (access.hasError || access.data == false) {
        return const Scaffold(
          body: Center(
            child: Text('Administration is unavailable for this account.'),
          ),
        );
      }
      if (!access.hasData) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      return FutureBuilder<AdminSnapshot>(
        future: snapshot,
        builder: (context, result) {
          if (result.hasError) {
            return Scaffold(
              appBar: AppBar(title: const Text('Administration')),
              body: Center(
                child: FilledButton(
                  onPressed: refresh,
                  child: const Text('Retry loading'),
                ),
              ),
            );
          }
          if (!result.hasData) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          final data = result.data!;
          return Scaffold(
            appBar: AppBar(
              title: const Text('Administration'),
              actions: [
                IconButton(
                  tooltip: 'Refresh administration data',
                  onPressed: refresh,
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Review submitted information before any venue fact is published.',
                ),
                const SizedBox(height: 16),
                _AdminLink(
                  'Manage users',
                  data.users.length,
                  Icons.people_outline,
                  () => _open(context, _UsersPage(data.users)),
                ),
                _AdminLink(
                  'Manage venues',
                  data.venues.length,
                  Icons.place_outlined,
                  () => _open(context, _VenuesPage(data.venues)),
                ),
                _AdminLink(
                  'Verify assessments',
                  data.assessments.length,
                  Icons.fact_check_outlined,
                  () => _open(
                    context,
                    _QueuePage(
                      title: 'Verify assessments',
                      records: data.assessments,
                      onDecision: widget.repository.decideAssessment,
                      onChanged: refresh,
                    ),
                  ),
                ),
                _AdminLink(
                  'Manage reported content',
                  data.reportedContent.length,
                  Icons.report_outlined,
                  () => _open(
                    context,
                    _ReportedContentPage(
                      records: data.reportedContent,
                      repository: widget.repository,
                      onChanged: refresh,
                    ),
                  ),
                ),
                _AdminLink(
                  'Approve business claims',
                  data.businessClaims.length,
                  Icons.business_outlined,
                  () => _open(
                    context,
                    _QueuePage(
                      title: 'Approve business claims',
                      records: data.businessClaims,
                      onDecision: widget.repository.decideBusinessClaim,
                      onChanged: refresh,
                    ),
                  ),
                ),
                _AdminLink(
                  'Analytics and statistics',
                  null,
                  Icons.bar_chart_outlined,
                  () => _open(context, _AnalyticsPage(data)),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

void _open(BuildContext context, Widget page) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

class _AdminLink extends StatelessWidget {
  const _AdminLink(this.title, this.count, this.icon, this.onTap);
  final String title;
  final int? count;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: count == null ? null : Text('$count records'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    ),
  );
}

class _UsersPage extends StatelessWidget {
  const _UsersPage(this.users);
  final List<AdminUserRecord> users;
  @override
  Widget build(BuildContext context) => _RecordPage(
    title: 'Manage users',
    empty: 'No users are available.',
    children: users
        .map(
          (user) => ListTile(
            title: Text(user.label),
            subtitle: Text('Role: ${user.role} · ID: ${user.id}'),
          ),
        )
        .toList(),
  );
}

class _VenuesPage extends StatelessWidget {
  const _VenuesPage(this.venues);
  final List<AdminVenueRecord> venues;
  @override
  Widget build(BuildContext context) => _RecordPage(
    title: 'Manage venues',
    empty: 'No venues are available.',
    children: venues
        .map(
          (venue) => ListTile(
            title: Text(venue.name),
            subtitle: Text('${venue.city} · ID: ${venue.id}'),
          ),
        )
        .toList(),
  );
}

class _RecordPage extends StatelessWidget {
  const _RecordPage({
    required this.title,
    required this.empty,
    required this.children,
  });
  final String title;
  final String empty;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: children.isEmpty
        ? Center(child: Text(empty))
        : ListView(padding: const EdgeInsets.all(16), children: children),
  );
}

typedef _DecisionAction = Future<void> Function(
  String id,
  AdminDecision decision,
  String reason,
);

class _QueuePage extends StatefulWidget {
  const _QueuePage({
    required this.title,
    required this.records,
    required this.onDecision,
    required this.onChanged,
  });
  final String title;
  final List<AdminQueueRecord> records;
  final _DecisionAction onDecision;
  final VoidCallback onChanged;
  @override
  State<_QueuePage> createState() => _QueuePageState();
}

class _QueuePageState extends State<_QueuePage> {
  final Set<String> decided = {};
  Future<void> decide(AdminQueueRecord record, AdminDecision decision) async {
    final reason = await _reasonDialog(
      context,
      decision == AdminDecision.approve ? 'Approve' : 'Reject',
    );
    if (reason == null) return;
    try {
      await widget.onDecision(record.id, decision, reason);
      if (!mounted) return;
      setState(() => decided.add(record.id));
      widget.onChanged();
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Decision recorded.')));
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Decision failed: $error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) => _RecordPage(
    title: widget.title,
    empty: 'No submissions are awaiting a decision.',
    children: widget.records
        .where((record) => !decided.contains(record.id))
        .map(
          (record) => Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(record.detail),
                  const SizedBox(height: 4),
                  Text(
                    'Submitted ${record.submittedAt.toLocal().toIso8601String().split('T').first}',
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton(
                        onPressed: () => decide(record, AdminDecision.reject),
                        child: const Text('Reject'),
                      ),
                      FilledButton(
                        onPressed: () => decide(record, AdminDecision.approve),
                        child: const Text('Approve decision'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        )
        .toList(),
  );
}

class _ReportedContentPage extends StatefulWidget {
  const _ReportedContentPage({
    required this.records,
    required this.repository,
    required this.onChanged,
  });
  final List<AdminQueueRecord> records;
  final AdminRepository repository;
  final VoidCallback onChanged;
  @override
  State<_ReportedContentPage> createState() => _ReportedContentPageState();
}

class _ReportedContentPageState extends State<_ReportedContentPage> {
  final Set<String> resolved = {};
  @override
  Widget build(BuildContext context) => _RecordPage(
    title: 'Manage reported content',
    empty: 'No content reports are awaiting review.',
    children: widget.records
        .where((record) => !resolved.contains(record.id))
        .map(
          (record) => Card(
            child: ListTile(
              title: Text(record.title),
              subtitle: Text(record.detail),
              trailing: TextButton(
                onPressed: () async {
                  final reason = await _reasonDialog(context, 'Resolve');
                  if (reason == null) return;
                  try {
                    await widget.repository.resolveReportedContent(
                      record.id,
                      reason,
                    );
                    if (!mounted) return;
                    setState(() => resolved.add(record.id));
                    widget.onChanged();
                  } catch (error) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Resolution failed: $error')),
                      );
                    }
                  }
                },
                child: const Text('Resolve'),
              ),
            ),
          ),
        )
        .toList(),
  );
}

class _AnalyticsPage extends StatelessWidget {
  const _AnalyticsPage(this.data);
  final AdminSnapshot data;
  @override
  Widget build(BuildContext context) => _RecordPage(
    title: 'Analytics and statistics',
    empty: 'No records are available.',
    children: [
      _Metric('Users', data.users.length),
      _Metric('Venues', data.venues.length),
      _Metric('Pending assessments', data.assessments.length),
      _Metric('Content reports', data.reportedContent.length),
      _Metric('Business claims', data.businessClaims.length),
    ],
  );
}

class _Metric extends StatelessWidget {
  const _Metric(this.label, this.value);
  final String label;
  final int value;
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(title: Text(label), trailing: Text('$value')),
  );
}

Future<String?> _reasonDialog(BuildContext context, String action) async {
  var reasonText = '';
  return showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text('$action with audit reason'),
      content: TextField(
        onChanged: (value) => reasonText = value,
        autofocus: true,
        maxLines: 3,
        maxLength: 1000,
        decoration: const InputDecoration(
          labelText: 'Reason',
          hintText: 'Explain the evidence and decision',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final reason = reasonText.trim();
            if (reason.length >= 10) Navigator.pop(dialogContext, reason);
          },
          child: const Text('Record decision'),
        ),
      ],
    ),
  );
}
