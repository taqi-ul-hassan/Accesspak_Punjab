import 'package:flutter/material.dart';

enum BusinessSubmissionStatus { pending, approved, rejected }

class BusinessVenue {
  const BusinessVenue(this.id, this.name, this.city, this.features);
  final String id;
  final String name;
  final String city;
  final List<String> features;
}

class BusinessClaimRecord {
  const BusinessClaimRecord({
    required this.id,
    required this.venueId,
    required this.ownerId,
    required this.status,
  });
  final String id;
  final String venueId;
  final String ownerId;
  final BusinessSubmissionStatus status;
}

class BusinessUpdateRecord {
  const BusinessUpdateRecord({
    required this.id,
    required this.venueId,
    required this.ownerId,
    required this.feature,
    required this.status,
  });
  final String id;
  final String venueId;
  final String ownerId;
  final String feature;
  final BusinessSubmissionStatus status;
}

/// Implementations attach the authenticated identity and enforce ownership in
/// server rules. Client-supplied claims never grant a role or publish evidence.
abstract interface class BusinessWorkflowRepository {
  Future<String?> currentOwnerId();
  Future<List<BusinessClaimRecord>> claimsForCurrentOwner();
  Future<List<BusinessUpdateRecord>> updatesForCurrentOwner();
  Future<String> submitClaim(String venueId, String relationshipEvidence);
  Future<String> submitUpdate(
    String venueId,
    String feature,
    String observation,
    String notes,
  );
}

class BusinessDashboardScreen extends StatefulWidget {
  const BusinessDashboardScreen({
    super.key,
    required this.repository,
    required this.venues,
  });
  final BusinessWorkflowRepository repository;
  final List<BusinessVenue> venues;

  @override
  State<BusinessDashboardScreen> createState() => _BusinessDashboardState();
}

class _BusinessDashboardState extends State<BusinessDashboardScreen> {
  late Future<
    ({
      String? ownerId,
      List<BusinessClaimRecord> claims,
      List<BusinessUpdateRecord> updates,
    })
  >
  records = _load();

  Future<
    ({
      String? ownerId,
      List<BusinessClaimRecord> claims,
      List<BusinessUpdateRecord> updates,
    })
  >
  _load() async {
    final ownerId = await widget.repository.currentOwnerId();
    if (ownerId == null) {
      return (
        ownerId: null,
        claims: <BusinessClaimRecord>[],
        updates: <BusinessUpdateRecord>[],
      );
    }
    final claims = await widget.repository.claimsForCurrentOwner();
    final updates = await widget.repository.updatesForCurrentOwner();
    return (
      ownerId: ownerId,
      claims: claims.where((claim) => claim.ownerId == ownerId).toList(),
      updates: updates.where((update) => update.ownerId == ownerId).toList(),
    );
  }

  void refresh() => setState(() => records = _load());

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Business dashboard')),
    body: FutureBuilder(
      future: records,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text('Could not load claims: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!;
        if (data.ownerId == null) {
          return const Center(child: Text('Sign in to manage a venue claim.'));
        }
        final approved = data.claims
            .where((claim) => claim.status == BusinessSubmissionStatus.approved)
            .toList();
        return ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Text(
              'Your venue requests',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'A submitted claim or update is pending until reviewed. It does not verify accessibility.',
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => ClaimVenueScreen(
                      repository: widget.repository,
                      venues: widget.venues,
                    ),
                  ),
                );
                refresh();
              },
              icon: const Icon(Icons.add_business_outlined),
              label: const Text('Claim a venue'),
            ),
            const SizedBox(height: 12),
            for (final claim in data.claims)
              Card(
                child: ListTile(
                  title: Text(_name(claim.venueId)),
                  subtitle: Text('Claim: ${claim.status.name}'),
                ),
              ),
            if (data.claims.isEmpty) const Text('No claims submitted yet.'),
            const SizedBox(height: 20),
            Text(
              'Manage approved listings',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (approved.isEmpty) const Text('No approved venue claims yet.'),
            for (final claim in approved)
              Card(
                child: ListTile(
                  title: Text(_name(claim.venueId)),
                  subtitle: const Text('Approved owner claim'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    final venue = widget.venues
                        .where((v) => v.id == claim.venueId)
                        .firstOrNull;
                    if (venue == null) return;
                    await Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => ManageBusinessListingScreen(
                          repository: widget.repository,
                          venue: venue,
                        ),
                      ),
                    );
                    refresh();
                  },
                ),
              ),
            const SizedBox(height: 20),
            Text(
              'Accessibility updates',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            for (final update in data.updates)
              ListTile(
                title: Text('${_name(update.venueId)} · ${update.feature}'),
                subtitle: Text('Update: ${update.status.name}'),
              ),
            if (data.updates.isEmpty) const Text('No updates submitted yet.'),
          ],
        );
      },
    ),
  );

  String _name(String id) =>
      widget.venues.where((venue) => venue.id == id).firstOrNull?.name ?? id;
}

class ClaimVenueScreen extends StatefulWidget {
  const ClaimVenueScreen({
    super.key,
    required this.repository,
    required this.venues,
  });
  final BusinessWorkflowRepository repository;
  final List<BusinessVenue> venues;
  @override
  State<ClaimVenueScreen> createState() => _ClaimVenueState();
}

class _ClaimVenueState extends State<ClaimVenueScreen> {
  final form = GlobalKey<FormState>();
  final evidence = TextEditingController();
  String? venueId;
  bool busy = false;
  String? error;
  @override
  void dispose() {
    evidence.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!(form.currentState?.validate() ?? false) || venueId == null) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.repository.submitClaim(venueId!, evidence.text.trim());
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Claim a venue')),
    body: Form(
      key: form,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Explain your relationship to this venue. A reviewer must approve the claim before any management access is granted.',
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: venueId,
            decoration: const InputDecoration(labelText: 'Venue'),
            items: widget.venues
                .map(
                  (venue) => DropdownMenuItem(
                    value: venue.id,
                    child: Text('${venue.name} · ${venue.city}'),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => venueId = value),
            validator: (value) => value == null ? 'Select a venue' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: evidence,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Relationship and contact evidence',
            ),
            validator: (value) => (value?.trim().length ?? 0) < 20
                ? 'Enter at least 20 characters'
                : null,
          ),
          if (error != null)
            Text(
              error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: busy ? null : submit,
            child: const Text('Submit claim for review'),
          ),
        ],
      ),
    ),
  );
}

class ManageBusinessListingScreen extends StatelessWidget {
  const ManageBusinessListingScreen({
    super.key,
    required this.repository,
    required this.venue,
  });
  final BusinessWorkflowRepository repository;
  final BusinessVenue venue;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(venue.name)),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(venue.city, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        const Text(
          'Approved claims allow you to propose corrections. Submitted accessibility updates require separate review.',
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => BusinessAccessibilityUpdateScreen(
                repository: repository,
                venue: venue,
              ),
            ),
          ),
          icon: const Icon(Icons.fact_check_outlined),
          label: const Text('Submit accessibility update'),
        ),
      ],
    ),
  );
}

class BusinessAccessibilityUpdateScreen extends StatefulWidget {
  const BusinessAccessibilityUpdateScreen({
    super.key,
    required this.repository,
    required this.venue,
  });
  final BusinessWorkflowRepository repository;
  final BusinessVenue venue;
  @override
  State<BusinessAccessibilityUpdateScreen> createState() =>
      _BusinessUpdateState();
}

class _BusinessUpdateState extends State<BusinessAccessibilityUpdateScreen> {
  final form = GlobalKey<FormState>();
  final notes = TextEditingController();
  String? feature;
  String? observation;
  bool busy = false;
  String? error;
  @override
  void dispose() {
    notes.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!(form.currentState?.validate() ?? false)) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.repository.submitUpdate(
        widget.venue.id,
        feature!,
        observation!,
        notes.text.trim(),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Accessibility update')),
    body: Form(
      key: form,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            widget.venue.name,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          const Text(
            'Describe only what you directly observed. Your update remains pending until reviewed.',
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: feature,
            decoration: const InputDecoration(
              labelText: 'Accessibility feature',
            ),
            items: widget.venue.features
                .map(
                  (value) => DropdownMenuItem(value: value, child: Text(value)),
                )
                .toList(),
            onChanged: (value) => setState(() => feature = value),
            validator: (value) => value == null ? 'Select a feature' : null,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: observation,
            decoration: const InputDecoration(
              labelText: 'Observed availability',
            ),
            items: const [
              DropdownMenuItem(value: 'available', child: Text('Available')),
              DropdownMenuItem(
                value: 'unavailable',
                child: Text('Unavailable'),
              ),
            ],
            onChanged: (value) => setState(() => observation = value),
            validator: (value) =>
                value == null ? 'Select an observation' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: notes,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Observation and evidence notes',
            ),
            validator: (value) => (value?.trim().length ?? 0) < 10
                ? 'Enter at least 10 characters'
                : null,
          ),
          if (error != null)
            Text(
              error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: busy ? null : submit,
            child: const Text('Submit update for review'),
          ),
        ],
      ),
    ),
  );
}
