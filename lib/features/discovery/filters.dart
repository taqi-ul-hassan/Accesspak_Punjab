part of '../../main.dart';

class FacilityFilters extends StatefulWidget {
  const FacilityFilters({super.key, required this.selected});
  final Set<String> selected;
  @override
  State<FacilityFilters> createState() => _FacilityFiltersState();
}

class _FacilityFiltersState extends State<FacilityFilters> {
  late Set<String> selected = {...widget.selected};
  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Accessibility filters',
    children: [
      Text(
        'Find facilities that fit your visit',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 12),
      const Text(
        'Each check applies only to matching venue types. Results include places where the facility is reported available; check the evidence before travel.',
      ),
      const SizedBox(height: 16),
      ...facilities.map(
        (f) => Card(
          child: CheckboxListTile(
            value: selected.contains(f),
            title: Text(f),
            subtitle: Text(
              'Applies to: ${venueChecklists.entries.where((entry) => entry.value.contains(f)).map((entry) => venueProfileLabels[entry.key]!).join(', ')}',
            ),
            onChanged: (v) => setState(
              () => v == true ? selected.add(f) : selected.remove(f),
            ),
          ),
        ),
      ),
      const SizedBox(height: 18),
      FilledButton(
        onPressed: () => Navigator.pop(context, selected),
        child: const Text('Show matching places'),
      ),
      TextButton(
        onPressed: () => setState(selected.clear),
        child: const Text('Clear filters'),
      ),
    ],
  );
}
