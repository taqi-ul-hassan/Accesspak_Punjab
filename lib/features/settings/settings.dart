part of '../../main.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    title: text(context, 'Settings', 'ترتیبات'),
    children: [
      Text(
        'Make AccessPak yours',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 18),
      Card(
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Urdu language'),
              subtitle: const Text('اردو زبان'),
              value: Local.of(context).urdu,
              onChanged: (_) => Local.of(context).toggle(),
            ),
            SwitchListTile(
              title: const Text('Dark background'),
              value: Db.box.get('dark', defaultValue: false) as bool,
              onChanged: (value) => Db.box.put('dark', value),
            ),
            ListTile(
              title: const Text('Text size'),
              subtitle: Slider(
                min: 1,
                max: 1.4,
                divisions: 4,
                label:
                    '${((Db.box.get('textScale', defaultValue: 1.0) as num) * 100).round()}%',
                value: (Db.box.get('textScale', defaultValue: 1.0) as num)
                    .toDouble(),
                onChanged: (v) => Db.box.put('textScale', v),
              ),
            ),
          ],
        ),
      ),
      settingsLink(
        context,
        Icons.backup_outlined,
        'Backup and restore',
        'Keep a portable copy of your records',
        const BackupScreen(),
      ),
      if (kDebugMode)
        settingsLink(
          context,
          Icons.fact_check_outlined,
          'Local review centre',
          'Development-only decisions on this device',
          const ReportsScreen(review: true),
        ),
      settingsLink(
        context,
        Icons.help_outline,
        'Accessibility guide',
        'Understand facilities and contribute observations',
        const HelpScreen(),
      ),
      settingsLink(
        context,
        Icons.info_outline,
        'About and privacy',
        'How AccessPak handles your information',
        const AboutScreen(),
      ),
    ],
  );
}

Widget settingsLink(
  BuildContext c,
  IconData icon,
  String title,
  String subtitle,
  Widget page,
) => Card(
  child: ListTile(
    leading: Icon(icon, color: green),
    title: Text(title),
    subtitle: Text(subtitle),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => open(c, page),
  ),
);
