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
              leading: const Icon(Icons.edit_outlined),
              title: Text(
                localCommunity.displayName.isEmpty
                    ? 'Edit local profile'
                    : localCommunity.displayName,
              ),
              subtitle: const Text('Name stored on this device'),
              onTap: () => open(
                context,
                EditLocalProfileScreen(
                  initialName: localCommunity.displayName,
                  saveName: localCommunity.saveDisplayName,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.accessibility_new_outlined),
              title: const Text('Accessibility preferences'),
              onTap: () => open(
                context,
                AccessibilityPreferencesScreen(
                  availableFeatures: reportFacilities.toList()..sort(),
                  initialFeatures: localCommunity.preferredFeatures,
                  saveFeatures: (features) =>
                      localCommunity.savePreferredFeatures(
                        features,
                        reportFacilities.toSet(),
                      ),
                ),
              ),
            ),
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
            ListTile(
              leading: const Icon(Icons.add_location_alt_outlined),
              title: const Text('My place submissions'),
              onTap: () => open(
                context,
                MyContributionsScreen(readSubmissions: readPlaceSubmissions),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.rate_review_outlined),
              title: const Text('My reviews'),
              onTap: () =>
                  open(context, MyReviewsScreen(readReviews: readLocalReviews)),
            ),
            ListTile(
              leading: const Icon(Icons.notifications_outlined),
              title: const Text('Activity updates'),
              onTap: () => open(
                context,
                LocalNotificationsScreen(
                  readReports: () => Db.reports,
                  readReviews: readLocalReviews,
                ),
              ),
            ),
          ],
        ),
      ),
      Card(
        child: Column(
          children: [
            if (FirebaseRuntime.mode != CloudMode.localOnly)
              ListTile(
                leading: const Icon(Icons.storefront_outlined),
                title: const Text('Business dashboard'),
                onTap: () => context.push('/business'),
              ),
            if (FirebaseRuntime.mode != CloudMode.localOnly &&
                FirebaseAuth.instance.currentUser != null)
              FutureBuilder<IdTokenResult>(
                future: FirebaseAuth.instance.currentUser!.getIdTokenResult(),
                builder: (context, token) =>
                    token.data?.claims?['admin'] == true
                    ? ListTile(
                        leading: const Icon(
                          Icons.admin_panel_settings_outlined,
                        ),
                        title: const Text('Administration'),
                        onTap: () => context.push('/admin'),
                      )
                    : const SizedBox.shrink(),
              ),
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
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Privacy and account'),
              onTap: () => open(
                context,
                PrivacyAndAccountScreen(
                  accountEmail: FirebaseRuntime.mode == CloudMode.localOnly
                      ? null
                      : FirebaseAuth.instance.currentUser?.email,
                  onSignOut:
                      FirebaseRuntime.mode == CloudMode.localOnly ||
                          FirebaseAuth.instance.currentUser == null
                      ? null
                      : () => FirebaseAuth.instance.signOut(),
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
