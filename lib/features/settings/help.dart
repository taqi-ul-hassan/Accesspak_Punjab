part of '../../main.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Accessibility guide',
    children: [
      Text(
        'Better observations help everyone',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 18),
      ...{
        'Venue-specific checklists': 'Each place shows the checks for its venue type. Hospitals share one checklist, parks share another, and checks such as lifts appear only where they are relevant. If a check does not apply to a specific location, record Not applicable rather than Unavailable.',
        'Step-free entrance': 'Describe the specific entrance and whether someone can reach it without steps. Include any thresholds or barriers.',
        'Ramp': 'Record the location, surface, handrails, and any steep sections. A ramp alone does not establish accessibility.',
        'Lift': 'Identify the building and floors served. Check whether the lift is operating and reachable.',
        'Accessible toilet': 'Describe the location, doorway, transfer space, and grab rails. Ask staff about access arrangements.',
        'Accessible parking': 'Record designated bays and the route from parking to the entrance.',
        'Status labels': 'Reported available and Reported unavailable describe records in this directory. They are not certified venue assessments. Unverified means more evidence is needed. Not applicable means the check does not fit that location. Facilities can change, so check the source and date.',
        'Submitting a useful report': 'Choose the correct place and facility, describe what you observed, and give your source. Photograph the facility clearly while respecting other people’s privacy.',
        'Review process': 'Use Settings, then Review centre to inspect local submissions. Approval updates the place detail. Rejection retains the report and reason in report history.',
      }.entries.map(
        (e) => Card(
          child: ExpansionTile(
            title: Text(e.key),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            children: [Text(e.value)],
          ),
        ),
      ),
    ],
  );
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'About and privacy',
    children: [
      const Icon(Icons.accessible_forward_rounded, size: 72, color: green),
      const SizedBox(height: 16),
      Text(
        'AccessPak Punjab',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      const SizedBox(height: 8),
      const Text(
        'Punjab accessibility directory · Version 1.1',
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 26),
      const Text(
        'AccessPak helps people explore public places and contribute facility observations. Place details retain their information source and date.',
      ),
      const SizedBox(height: 18),
      Text('Your information', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 8),
      const Text(
        'This edition stores places, reports, review decisions, bookmarks, photos, and preferences on your device. Export a backup before uninstalling or clearing app data. Everyone with access to this local app can open its review centre.',
      ),
      const SizedBox(height: 18),
      Text('Photos and sources', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 8),
      const Text(
        'Submit facility information and avoid faces, medical details, or private contact information. Share backup files only with people you trust.',
      ),
      const SizedBox(height: 18),
      Text(
        'Maps and external links',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: 8),
      const Text(
        'OpenStreetMap supplies map tiles over the internet. Loading a map connects to that service. Opening a source link launches an external website.',
      ),
      const SizedBox(height: 16),
      TextButton(
        onPressed: () =>
            launchUrl(Uri.parse('https://www.openstreetmap.org/copyright')),
        child: const Text('OpenStreetMap attribution'),
      ),
    ],
  );
}
