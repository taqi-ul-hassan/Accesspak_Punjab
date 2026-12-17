part of '../../main.dart';

class GeoMap extends ConsumerStatefulWidget {
  const GeoMap({super.key});
  @override
  ConsumerState<GeoMap> createState() => _GeoMapState();
}

class _GeoMapState extends ConsumerState<GeoMap> {
  late final TextEditingController search;
  @override
  void initState() {
    super.initState();
    search = TextEditingController(text: ref.read(discoveryProvider).query);
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(discoveryProvider, (_, next) {
      if (search.text != next.query) {
        search.value = TextEditingValue(
          text: next.query,
          selection: TextSelection.collapsed(offset: next.query.length),
        );
      }
    });
    final discovery = ref.watch(discoveryProvider);
    final results = filterDiscoveredPlaces(Db.places, discovery);
    final cities =
        Db.places.map((p) => p['city'] as String? ?? '').toSet().toList()
          ..remove('')
          ..sort();
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, bounds) {
          if (bounds.maxWidth >= 900) {
            return Row(
              children: [
                SizedBox(
                  width: 380,
                  child: SafeArea(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: controls(context, discovery, cities),
                        ),
                        Expanded(
                          child: resultsList(
                            context,
                            results,
                            discovery.selectedVenueId,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: map(context, results, discovery.selectedVenueId),
                ),
              ],
            );
          }
          return Stack(
            children: [
              map(context, results, discovery.selectedVenueId),
              SafeArea(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: controls(context, discovery, cities),
                  ),
                ),
              ),
              DraggableScrollableSheet(
                initialChildSize: .28,
                minChildSize: .14,
                maxChildSize: .78,
                snap: true,
                snapSizes: const [.14, .28, .78],
                builder: (context, controller) => DecoratedBox(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(22),
                    ),
                    boxShadow: const [
                      BoxShadow(blurRadius: 14, color: Color(0x22000000)),
                    ],
                  ),
                  child: resultsList(
                    context,
                    results,
                    discovery.selectedVenueId,
                    controller: controller,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget controls(
    BuildContext context,
    DiscoveryState discovery,
    List<String> cities,
  ) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: search,
        onChanged: (value) =>
            ref.read(discoveryProvider.notifier).setQuery(value),
        decoration: InputDecoration(
          hintText: text(
            context,
            'Search places, cities or categories',
            'جگہیں، شہر یا اقسام تلاش کریں',
          ),
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
        ),
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          Expanded(
            child: Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: cities.contains(discovery.city)
                        ? discovery.city
                        : 'All cities',
                    isExpanded: true,
                    items: ['All cities', ...cities]
                        .map(
                          (name) =>
                              DropdownMenuItem(value: name, child: Text(name)),
                        )
                        .toList(),
                    onChanged: (value) => ref
                        .read(discoveryProvider.notifier)
                        .setCity(value ?? 'All cities'),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.tonalIcon(
            onPressed: () async {
              final choice = await open<Set<String>>(
                context,
                FacilityFilters(selected: discovery.requiredFacilities),
              );
              if (choice != null && mounted) {
                ref.read(discoveryProvider.notifier).setFacilities(choice);
              }
            },
            icon: const Icon(Icons.tune),
            label: Text('Filters ${discovery.requiredFacilities.length}'),
          ),
          IconButton(
            tooltip: 'Open list',
            onPressed: () => open(context, const Explore()),
            icon: const Icon(Icons.view_list),
          ),
        ],
      ),
    ],
  );

  Widget map(
    BuildContext context,
    List<Map<String, dynamic>> results,
    String? selectedId,
  ) => FlutterMap(
    options: const MapOptions(
      initialCenter: LatLng(31.1, 72.0),
      initialZoom: 6,
    ),
    children: [
      TileLayer(
        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
        userAgentPackageName: 'pk.accesspak.punjab',
      ),
      MarkerLayer(
        markers: results.map((place) {
          final id = place['id'] as String;
          return Marker(
            point: LatLng(
              (place['lat'] as num).toDouble(),
              (place['lng'] as num).toDouble(),
            ),
            width: 48,
            height: 48,
            child: IconButton.filled(
              tooltip: 'Select ${place['name']}',
              onPressed: () =>
                  ref.read(discoveryProvider.notifier).selectVenue(id),
              icon: Icon(
                Icons.place,
                color: selectedId == id ? Colors.white : green,
              ),
              style: IconButton.styleFrom(
                backgroundColor: selectedId == id
                    ? green
                    : Theme.of(context).colorScheme.surface,
              ),
            ),
          );
        }).toList(),
      ),
      RichAttributionWidget(
        attributions: [
          TextSourceAttribution(
            'OpenStreetMap contributors',
            onTap: () =>
                launchUrl(Uri.parse('https://www.openstreetmap.org/copyright')),
          ),
        ],
      ),
    ],
  );

  Widget resultsList(
    BuildContext context,
    List<Map<String, dynamic>> results,
    String? selectedId, {
    ScrollController? controller,
  }) => ListView.builder(
    controller: controller,
    padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
    itemCount: results.length + 1,
    itemBuilder: (context, index) {
      if (index == 0) {
        return Column(
          children: [
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                '${results.length} places',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            if (results.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  text(context, 'No matching places', 'کوئی جگہ نہیں ملی'),
                ),
              ),
          ],
        );
      }
      final place = results[index - 1];
      final facts = place['facilities'] as Map? ?? {};
      final available = facts.values
          .where((f) => f is Map && f['status'] == 'Confirmed available')
          .length;
      final unknown = facts.values
          .where((f) => f is Map && f['status'] == 'Needs verification')
          .length;
      return Card(
        color: place['id'] == selectedId
            ? Theme.of(context).colorScheme.primaryContainer
            : null,
        child: InkWell(
          onTap: () => open(context, Details(place['id'] as String)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place['name'] as String,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  '${place['category'] ?? 'Place'} · ${place['city'] ?? ''}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 12,
                  children: [
                    Text(
                      '$available available',
                      style: const TextStyle(color: green),
                    ),
                    if (unknown > 0) Text('$unknown unverified'),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'View accessibility',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
