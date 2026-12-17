part of '../../main.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => PageFrame(
    title: text(context, 'Profile', 'پروفائل'),
    children: [
      Text('Your AccessPak', style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 8),
      const Text('Places and reports saved on this device'),
      const SizedBox(height: 16),
      if (FirebaseRuntime.mode == CloudMode.localOnly)
        const Card(
          child: ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('Guest profile'),
            subtitle: Text('Cloud accounts are not configured in this build.'),
          ),
        )
      else
        StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            final user = snapshot.data;
            return Card(
              child: ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(user?.email ?? 'Sign in or create an account'),
                subtitle: Text(
                  user == null ? 'Guest access' : 'Firebase account',
                ),
                trailing: Icon(user == null ? Icons.login : Icons.logout),
                onTap: user == null
                    ? () => open(
                        context,
                        AuthWelcomeScreen(
                          auth: FirebaseAccountRepository(
                            FirebaseAuth.instance,
                          ),
                          onGuest: () =>
                              Navigator.of(context)
                                  .popUntil((route) => route.isFirst),
                          onAuthenticated: () =>
                              Navigator.of(context)
                                  .popUntil((route) => route.isFirst),
                        ),
                      )
                    : () async {
                        await FirebaseAuth.instance.signOut();
                        if (context.mounted) message(context, 'Signed out.');
                      },
              ),
            );
          },
        ),
      Card(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.bookmark_outline),
              title: Text('${savedIds.length} saved places'),
              onTap: () => open(context, const SavedScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.article_outlined),
              title: Text('${Db.reports.length} reports'),
              onTap: () => open(context, const ReportsScreen()),
            ),
          ],
        ),
      ),
      Card(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.settings_outlined),
              title: const Text('Settings and language'),
              onTap: () => open(context, const SettingsScreen()),
            ),
            ListTile(
              leading: const Icon(Icons.backup_outlined),
              title: const Text('Backup and restore'),
              onTap: () => open(context, const BackupScreen()),
            ),
          ],
        ),
      ),
    ],
  );
}
