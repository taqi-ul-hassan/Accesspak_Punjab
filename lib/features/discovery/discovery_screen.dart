part of '../../main.dart';

class Explore extends ConsumerStatefulWidget {
  const Explore({super.key});
  @override
  ConsumerState<Explore> createState() => _Explore();
}

class _Explore extends ConsumerState<Explore> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(discoveryProvider).query,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext c) {
    ref.listen(discoveryProvider, (_, next) {
      if (_searchController.text != next.query) {
        _searchController.value = TextEditingValue(
          text: next.query,
          selection: TextSelection.collapsed(offset: next.query.length),
        );
      }
    });
    final discovery = ref.watch(discoveryProvider);
    final cat = discovery.category;
    final requiredFacilities = discovery.requiredFacilities;
    final theme = Theme.of(c);
    final cities = Db.places
        .map((p) => p['city'] as String? ?? '')
        .toSet()
        .length;
    final categories =
        Db.places
            .map((p) => p['category'] as String? ?? 'Other')
            .toSet()
            .toList()
          ..sort();
    final results = filterDiscoveredPlaces(Db.places, discovery);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: green.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.accessible_forward_rounded, color: green),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'AccessPak',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 18, height: 1.1),
                  ),
                  Text(
                    'PUNJAB DIRECTORY',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w700,
                      color: green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => open(c, const SettingsScreen()),
            icon: const Icon(Icons.tune_rounded),
          ),
          IconButton(
            onPressed: Local.of(c).toggle,
            icon: const Icon(Icons.language),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => open(c, const AddPlaceScreen()),
        icon: const Icon(Icons.add_location_alt_outlined),
        label: Text(text(c, 'Add place', 'جگہ شامل کریں')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 100),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xff124d3e), Color(0xff248266)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text(c, 'ACCESSIBILITY, AT A GLANCE', 'قابل رسائی مقامات'),
                  style: const TextStyle(
                    color: Color(0xffc3e7d6),
                    fontSize: 10,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  text(
                    c,
                    'Find places that\nwork for your visit.',
                    'اپنے سفر کے لیے مناسب جگہ تلاش کریں',
                  ),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 27,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 17),
                Row(
                  children: [
                    _ExploreStat(value: '${Db.places.length}', label: 'PLACES'),
                    const SizedBox(width: 22),
                    _ExploreStat(value: '$cities', label: 'CITIES'),
                    const SizedBox(width: 22),
                    _ExploreStat(
                      value: '${venueChecklists.length}',
                      label: 'VENUE TYPES',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _searchController,
            onChanged: (v) => ref.read(discoveryProvider.notifier).setQuery(v),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search_rounded, color: green),
              hintText: text(
                c,
                'Search by place, city or address',
                'جگہ، شہر یا پتے سے تلاش کریں',
              ),
              suffixIcon: IconButton(
                onPressed: () => open(c, const GeoMap()),
                icon: const Icon(Icons.map_outlined),
                tooltip: 'Open map',
              ),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => open(
              c,
              CategoryBrowseScreen(
                places: Db.places,
                openVenue: (context, id) => open(context, Details(id)),
              ),
            ),
            icon: const Icon(Icons.category_outlined),
            label: const Text('Browse venue categories'),
          ),
          Row(
            children: [
              Text(
                'CATEGORIES',
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),
              const Spacer(),
              Text(
                '${results.length} results',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length + 1,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, index) {
                final value = index == 0 ? 'All' : categories[index - 1];
                return ChoiceChip(
                  label: Text(value == 'All' ? text(c, 'All', 'تمام') : value),
                  selected: cat == value,
                  onSelected: (_) =>
                      ref.read(discoveryProvider.notifier).setCategory(value),
                  showCheckmark: false,
                  labelStyle: TextStyle(
                    color: cat == value
                        ? Colors.white
                        : theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  selectedColor: green,
                  backgroundColor: theme.colorScheme.surface,
                  side: BorderSide(
                    color: cat == value
                        ? green
                        : theme.colorScheme.outlineVariant,
                  ),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            onPressed: () async {
              final selected = await open<Set<String>>(
                c,
                FacilityFilters(selected: requiredFacilities),
              );
              if (selected != null && mounted) {
                ref.read(discoveryProvider.notifier).setFacilities(selected);
              }
            },
            icon: const Icon(Icons.filter_list_rounded),
            label: Text(
              requiredFacilities.isEmpty
                  ? 'Filter by accessibility'
                  : '${requiredFacilities.length} accessibility checks selected',
            ),
          ),
          if (requiredFacilities.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Wrap(
                spacing: 6,
                children: requiredFacilities
                    .map(
                      (f) => InputChip(
                        label: Text(f),
                        onDeleted: () => ref
                            .read(discoveryProvider.notifier)
                            .setFacilities({...requiredFacilities}..remove(f)),
                      ),
                    )
                    .toList(),
              ),
            ),
          ...results.map((p) => PlaceTile(p)),
          if (results.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 38,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'No places match your search',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Try another city or remove a facility filter.',
                      style: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ExploreStat extends StatelessWidget {
  const _ExploreStat({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w800,
        ),
      ),
      Text(
        label,
        style: const TextStyle(
          color: Color(0xffc3e7d6),
          fontSize: 9,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}

class PlaceTile extends StatelessWidget {
  const PlaceTile(this.p, {super.key});
  final Map<String, dynamic> p;
  @override
  Widget build(BuildContext c) {
    final facts = Map<String, dynamic>.from(p['facilities'] as Map);
    final checklist = checklistFor(p);
    final counts = checklistStatusCounts(p);
    final known = checklist.where((f) {
      final fact = Map<String, dynamic>.from(
        (facts[f] as Map?) ?? const <String, dynamic>{},
      );
      return [
        'Confirmed available',
        'Confirmed unavailable',
        'Not applicable',
      ].contains(fact['status']);
    }).length;
    final lead = leadFacilityFor(p);
    final image = p['venueImage'] as String? ?? lead['image'] as String?;
    final category = p['category'] as String? ?? 'Place';
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => open(c, Details(p['id'] as String)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: SizedBox(
                  width: 92,
                  height: 104,
                  child: image == null
                      ? ColoredBox(
                          color: green.withValues(alpha: .1),
                          child: const Icon(
                            Icons.location_city_outlined,
                            color: green,
                            size: 32,
                          ),
                        )
                      : Image.asset(
                          image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const ColoredBox(
                            color: Color(0xffe9f3ee),
                            child: Icon(
                              Icons.location_city_outlined,
                              color: green,
                            ),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            category.toUpperCase(),
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: green,
                              fontSize: 10,
                              letterSpacing: 1,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.fact_check_outlined,
                          size: 15,
                          color: known == checklist.length
                              ? green
                              : Theme.of(c).colorScheme.outline,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          '$known/${checklist.length} reported',
                          style: TextStyle(
                            fontSize: 11,
                            color: Theme.of(c).colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      p['name'] as String,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.place_outlined,
                          size: 14,
                          color: Theme.of(c).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            '${p['city'] ?? ''} · ${p['address']}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              height: 1.2,
                              color: Theme.of(c).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Wrap(
                      spacing: 6,
                      runSpacing: 5,
                      children: [
                        if (counts['available']! > 0)
                          _AccessTag(
                            '${counts['available']} reported available',
                            color: green,
                          ),
                        if (counts['unavailable']! > 0)
                          _AccessTag(
                            '${counts['unavailable']} reported unavailable',
                            color: Colors.red.shade700,
                          ),
                        if (counts['pending']! > 0)
                          _AccessTag(
                            '${counts['pending']} to verify',
                            color: Colors.orange.shade800,
                          ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'View accessibility',
                            style: TextStyle(
                              fontSize: 11,
                              color: green,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints.tightFor(
                            width: 30,
                            height: 28,
                          ),
                          tooltip: 'Save place',
                          onPressed: () => toggleSaved(p['id'] as String),
                          icon: Icon(
                            savedIds.contains(p['id'])
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            size: 19,
                            color: green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccessTag extends StatelessWidget {
  const _AccessTag(this.label, {required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .09),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700),
    ),
  );
}

class _ChecklistOverview extends StatelessWidget {
  const _ChecklistOverview({required this.counts, required this.total});
  final Map<String, int> counts;
  final int total;

  @override
  Widget build(BuildContext context) {
    final checked =
        counts['available']! +
        counts['unavailable']! +
        counts['notApplicable']!;
    final progress = total == 0 ? 0.0 : checked / total;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.fact_check_outlined, color: green, size: 19),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Accessibility checklist',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
              ),
              Text(
                '$checked of $total reported',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: Theme.of(context)
                  .colorScheme
                  .surfaceContainerHighest,
              color: green,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 18,
            runSpacing: 10,
            children: [
              _ChecklistMetric(
                'Reported available',
                counts['available']!,
                green,
              ),
              _ChecklistMetric(
                'Reported unavailable',
                counts['unavailable']!,
                Colors.red.shade700,
              ),
              _ChecklistMetric(
                'To verify',
                counts['pending']!,
                Colors.orange.shade800,
              ),
              if (counts['notApplicable']! > 0)
                _ChecklistMetric(
                  'Not applicable',
                  counts['notApplicable']!,
                  Colors.blueGrey,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChecklistMetric extends StatelessWidget {
  const _ChecklistMetric(this.label, this.value, this.color);
  final String label;
  final int value;
  final Color color;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(width: 6),
      Text(
        '$value $label',
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}
