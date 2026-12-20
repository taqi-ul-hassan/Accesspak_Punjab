part of '../main.dart';

void message(BuildContext context, String value) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
List<String> get savedIds =>
    List<String>.from(Db.box.get('saved', defaultValue: <String>[]));
Future<void> toggleSaved(String id) async {
  final ids = savedIds;
  ids.contains(id) ? ids.remove(id) : ids.add(id);
  await Db.box.put('saved', ids);
}

String statusLabel(String? status) => switch (status) {
  'Confirmed available' => 'Reported available',
  'Confirmed unavailable' => 'Reported unavailable',
  'Not applicable' => 'Not applicable',
  _ => 'Unverified',
};
String placeName(String id) =>
    Db.places
        .where((p) => p['id'] == id)
        .map((p) => p['name'] as String)
        .firstOrNull ??
    'Place';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: ValueListenableBuilder<Box>(
      valueListenable: Db.box.listenable(),
      builder: (_, _, _) => [
        GeoMap(),
        SavedScreen(),
        ContributeScreen(),
        CommunityScreen(),
        ProfileScreen(),
      ][index],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) => setState(() => index = value),
      destinations: [
        NavigationDestination(
          icon: const Icon(Icons.map_outlined),
          selectedIcon: const Icon(Icons.map),
          label: text(context, 'Explore', 'دریافت'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.bookmark_border),
          selectedIcon: const Icon(Icons.bookmark),
          label: text(context, 'Saved', 'محفوظ'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.article_outlined),
          selectedIcon: const Icon(Icons.article),
          label: text(context, 'Contribute', 'حصہ ڈالیں'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.people_outline),
          selectedIcon: const Icon(Icons.people),
          label: text(context, 'Community', 'برادری'),
        ),
        NavigationDestination(
          icon: const Icon(Icons.person_outline),
          selectedIcon: const Icon(Icons.person),
          label: text(context, 'Profile', 'پروفائل'),
        ),
      ],
    ),
  );
}
