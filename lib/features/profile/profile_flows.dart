import 'package:flutter/material.dart';

typedef ReadLocalRecords = List<Map<String, dynamic>> Function();

class EditLocalProfileScreen extends StatefulWidget {
  const EditLocalProfileScreen({
    super.key,
    required this.initialName,
    required this.saveName,
  });
  final String initialName;
  final Future<void> Function(String) saveName;
  @override
  State<EditLocalProfileScreen> createState() => _EditLocalProfileScreenState();
}

class _EditLocalProfileScreenState extends State<EditLocalProfileScreen> {
  late final TextEditingController name = TextEditingController(
    text: widget.initialName,
  );
  String? error;
  bool busy = false;
  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  Future<void> save() async {
    final value = name.text.trim();
    if (value.isEmpty || value.length > 100) {
      setState(() => error = 'Enter a name up to 100 characters.');
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.saveName(value);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Edit local profile')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('This name is stored on this device.'),
        TextField(
          controller: name,
          maxLength: 100,
          decoration: const InputDecoration(labelText: 'Display name'),
        ),
        if (error != null)
          Text(
            error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        FilledButton(
          onPressed: busy ? null : save,
          child: const Text('Save name'),
        ),
      ],
    ),
  );
}

class AccessibilityPreferencesScreen extends StatefulWidget {
  const AccessibilityPreferencesScreen({
    super.key,
    required this.availableFeatures,
    required this.initialFeatures,
    required this.saveFeatures,
  });
  final List<String> availableFeatures;
  final Set<String> initialFeatures;
  final Future<void> Function(Set<String>) saveFeatures;
  @override
  State<AccessibilityPreferencesScreen> createState() =>
      _AccessibilityPreferencesScreenState();
}

class _AccessibilityPreferencesScreenState
    extends State<AccessibilityPreferencesScreen> {
  late final Set<String> selected = {...widget.initialFeatures};
  bool busy = false;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Accessibility preferences')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Choose features you commonly need. Venue checks remain place-specific and may be unknown.',
        ),
        for (final feature in widget.availableFeatures)
          CheckboxListTile(
            title: Text(feature),
            value: selected.contains(feature),
            onChanged: (value) => setState(
              () => value == true
                  ? selected.add(feature)
                  : selected.remove(feature),
            ),
          ),
        FilledButton(
          onPressed: busy
              ? null
              : () async {
                  setState(() => busy = true);
                  try {
                    await widget.saveFeatures(Set.unmodifiable(selected));
                    if (context.mounted) Navigator.pop(context);
                  } finally {
                    if (mounted) setState(() => busy = false);
                  }
                },
          child: const Text('Save preferences'),
        ),
      ],
    ),
  );
}

class MyContributionsScreen extends StatelessWidget {
  const MyContributionsScreen({super.key, required this.readSubmissions});
  final ReadLocalRecords readSubmissions;
  @override
  Widget build(BuildContext context) {
    final items = readSubmissions();
    return Scaffold(
      appBar: AppBar(title: const Text('My place submissions')),
      body: items.isEmpty
          ? const Center(child: Text('No place submissions on this device.'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) => Card(
                child: ListTile(
                  title: Text(items[i]['name']?.toString() ?? 'Place'),
                  subtitle: Text(
                    '${items[i]['city'] ?? ''} · ${items[i]['state'] ?? 'pending'}',
                  ),
                ),
              ),
            ),
    );
  }
}

class MyReviewsScreen extends StatelessWidget {
  const MyReviewsScreen({super.key, required this.readReviews});
  final ReadLocalRecords readReviews;
  @override
  Widget build(BuildContext context) {
    final items = readReviews();
    return Scaffold(
      appBar: AppBar(title: const Text('My reviews')),
      body: items.isEmpty
          ? const Center(child: Text('No reviews on this device.'))
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) => Card(
                child: ListTile(
                  title: Text(items[i]['venueName']?.toString() ?? 'Place'),
                  subtitle: Text(
                    '${items[i]['state'] ?? 'pending'} · ${items[i]['body'] ?? ''}',
                  ),
                ),
              ),
            ),
    );
  }
}

class LocalNotificationsScreen extends StatelessWidget {
  const LocalNotificationsScreen({
    super.key,
    required this.readReports,
    required this.readReviews,
  });
  final ReadLocalRecords readReports;
  final ReadLocalRecords readReviews;
  @override
  Widget build(BuildContext context) {
    final decisions = [...readReports(), ...readReviews()]
        .where(
          (item) => item['state'] == 'approved' || item['state'] == 'rejected',
        )
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Activity updates')),
      body: decisions.isEmpty
          ? const Center(child: Text('No review decisions on this device yet.'))
          : ListView.builder(
              itemCount: decisions.length,
              itemBuilder: (context, i) => ListTile(
                leading: Icon(
                  decisions[i]['state'] == 'approved'
                      ? Icons.check_circle_outline
                      : Icons.cancel_outlined,
                ),
                title: Text('Submission ${decisions[i]['state']}'),
                subtitle: Text(
                  decisions[i]['reviewNotes']?.toString() ??
                      'Review decision recorded locally.',
                ),
              ),
            ),
    );
  }
}

class PrivacyAndAccountScreen extends StatelessWidget {
  const PrivacyAndAccountScreen({
    super.key,
    required this.accountEmail,
    required this.onSignOut,
  });
  final String? accountEmail;
  final Future<void> Function()? onSignOut;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Privacy and account')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          accountEmail == null ? 'Guest mode' : 'Signed in as $accountEmail',
        ),
        const SizedBox(height: 16),
        const Text(
          'Local places, reports, photos and preferences remain on this device unless you export a backup or explicitly submit data to a configured cloud service.',
        ),
        const SizedBox(height: 16),
        const Text(
          'Use Backup and restore in Profile to export local records.',
        ),
        if (onSignOut != null)
          FilledButton(
            onPressed: () async {
              await onSignOut!();
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Sign out'),
          ),
      ],
    ),
  );
}
