import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';

import '../directory/domain/checklists.dart';

/// A submission request, not an approved venue or verified assessment.
class VenueContributionDraft {
  const VenueContributionDraft({
    required this.name,
    required this.category,
    required this.address,
    required this.city,
    required this.location,
    required this.locationSource,
    required this.observations,
    this.photoBytes,
  });
  final String name;
  final String category;
  final String address;
  final String city;
  final LatLng location;
  final String locationSource;
  final Map<String, String> observations;
  final Uint8List? photoBytes;
}

/// The caller stores a pending submission and returns its tracking ID.
typedef SubmitVenueContribution = Future<String> Function(
  VenueContributionDraft draft,
);

class VenueContributionJourney extends StatefulWidget {
  const VenueContributionJourney({
    super.key,
    required this.onSubmit,
    this.imagePicker,
    this.initialLocation,
  });
  final SubmitVenueContribution onSubmit;
  final ImagePicker? imagePicker;
  final LatLng? initialLocation;
  @override
  State<VenueContributionJourney> createState() =>
      _VenueContributionJourneyState();
}

class _VenueContributionJourneyState extends State<VenueContributionJourney> {
  final name = TextEditingController();
  final address = TextEditingController();
  final city = TextEditingController();
  final source = TextEditingController();
  final form = GlobalKey<FormState>();
  int step = 0;
  String category = venueCategoryProfiles.keys.first;
  LatLng? point;
  Uint8List? photo;
  final Map<String, String> observations = {};
  bool busy = false;
  String? error;
  String? trackingId;

  @override
  void initState() {
    super.initState();
    point = widget.initialLocation;
  }

  @override
  void dispose() {
    name.dispose();
    address.dispose();
    city.dispose();
    source.dispose();
    super.dispose();
  }

  String get profile => venueCategoryProfiles[category]!;
  List<String> get features => venueChecklists[profile] ?? const [];

  void next() {
    if (step == 0 && point == null) {
      setState(() => error = 'Tap the map to choose a location.');
      return;
    }
    if (step == 1 && !(form.currentState?.validate() ?? false)) return;
    if (step == 2 && observations.isEmpty) {
      setState(() => error = 'Assess at least one relevant feature.');
      return;
    }
    setState(() {
      error = null;
      step++;
    });
  }

  Future<void> pickPhoto() async {
    try {
      final file = await (widget.imagePicker ?? ImagePicker()).pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 80,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (bytes.length > 5 * 1024 * 1024) {
        throw const FormatException('Choose an image smaller than 5 MB.');
      }
      if (mounted) {
        setState(() {
          photo = bytes;
          error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    }
  }

  Future<void> submit() async {
    if (point == null ||
        observations.isEmpty ||
        [
          name,
          address,
          city,
          source,
        ].any((field) => field.text.trim().isEmpty)) {
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final id = await widget.onSubmit(
        VenueContributionDraft(
          name: name.text.trim(),
          category: category,
          address: address.text.trim(),
          city: city.text.trim(),
          location: point!,
          locationSource: source.text.trim(),
          observations: Map.unmodifiable(observations),
          photoBytes: photo,
        ),
      );
      if (mounted) {
        setState(() {
          trackingId = id;
          step = 5;
        });
      }
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const titles = [
      'Choose location',
      'Venue information',
      'Accessibility survey',
      'Evidence photo',
      'Review submission',
      'Submission received',
    ];
    return Scaffold(
      appBar: AppBar(title: Text(titles[step])),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                if (step < 5) LinearProgressIndicator(value: (step + 1) / 6),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Text(
                        titles[step],
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      switch (step) {
                        0 => _locationStep(),
                        1 => _informationStep(),
                        2 => _surveyStep(),
                        3 => _evidenceStep(),
                        4 => _reviewStep(),
                        _ => _confirmationStep(),
                      },
                      if (error != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Text(
                            error!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (step < 5)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        if (step > 0)
                          TextButton(
                            onPressed: busy
                                ? null
                                : () => setState(() => step--),
                            child: const Text('Back'),
                          ),
                        const Spacer(),
                        FilledButton(
                          onPressed: busy
                              ? null
                              : step == 4
                              ? submit
                              : next,
                          child: Text(
                            busy
                                ? 'Submitting…'
                                : step == 4
                                ? 'Submit for review'
                                : 'Continue',
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _locationStep() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Tap the map to place the venue pin. This identifies the location only; it does not verify accessibility.',
      ),
      const SizedBox(height: 12),
      SizedBox(
        height: 330,
        child: FlutterMap(
          options: MapOptions(
            initialCenter: const LatLng(30.673, 73.102),
            initialZoom: 11,
            onTap: (_, value) => setState(() {
              point = value;
              error = null;
            }),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'pk.accesspak.punjab',
            ),
            if (point != null)
              MarkerLayer(
                markers: [
                  Marker(
                    point: point!,
                    child: const Icon(
                      Icons.location_on,
                      size: 42,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            const RichAttributionWidget(
              attributions: [
                TextSourceAttribution('OpenStreetMap contributors'),
              ],
            ),
          ],
        ),
      ),
      if (point != null)
        Text(
          'Pin: ${point!.latitude.toStringAsFixed(5)}, ${point!.longitude.toStringAsFixed(5)}',
        ),
    ],
  );

  Widget _informationStep() => Form(
    key: form,
    child: Column(
      children: [
        TextFormField(
          controller: name,
          decoration: const InputDecoration(labelText: 'Venue name'),
          validator: _required,
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: category,
          decoration: const InputDecoration(labelText: 'Venue category'),
          items: venueCategoryProfiles.keys
              .map(
                (value) => DropdownMenuItem(value: value, child: Text(value)),
              )
              .toList(),
          onChanged: (value) => setState(() {
            category = value!;
            observations.clear();
          }),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: city,
          decoration: const InputDecoration(labelText: 'City'),
          validator: _required,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: address,
          decoration: const InputDecoration(labelText: 'Street address'),
          validator: _required,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: source,
          decoration: const InputDecoration(
            labelText: 'Location source',
            hintText: 'Your visit or an official address source',
          ),
          validator: _required,
        ),
      ],
    ),
  );

  Widget _surveyStep() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Record only what you observed. Leave a feature unassessed if unsure.',
      ),
      const SizedBox(height: 10),
      for (final feature in features)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  feature,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'available', label: Text('Available')),
                    ButtonSegment(
                      value: 'unavailable',
                      label: Text('Unavailable'),
                    ),
                    ButtonSegment(value: 'unknown', label: Text('Unsure')),
                  ],
                  selected: {observations[feature] ?? 'unknown'},
                  onSelectionChanged: (value) => setState(() {
                    if (value.first == 'unknown') {
                      observations.remove(feature);
                    } else {
                      observations[feature] = value.first;
                    }
                    error = null;
                  }),
                ),
              ],
            ),
          ),
        ),
    ],
  );

  Widget _evidenceStep() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Add an optional photo of the feature you assessed. Please avoid people or private information.',
      ),
      const SizedBox(height: 16),
      OutlinedButton.icon(
        onPressed: pickPhoto,
        icon: const Icon(Icons.add_photo_alternate_outlined),
        label: Text(photo == null ? 'Choose photo' : 'Replace photo'),
      ),
      if (photo != null) ...[
        const SizedBox(height: 12),
        Image.memory(
          photo!,
          height: 180,
          fit: BoxFit.contain,
          semanticLabel: 'Selected evidence photo',
        ),
        TextButton(
          onPressed: () => setState(() => photo = null),
          child: const Text('Remove photo'),
        ),
      ],
    ],
  );

  Widget _reviewStep() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(name.text.trim(), style: Theme.of(context).textTheme.titleLarge),
      Text('$category · ${city.text.trim()}'),
      Text(address.text.trim()),
      const SizedBox(height: 12),
      Text('Location source: ${source.text.trim()}'),
      Text(
        'Pin: ${point?.latitude.toStringAsFixed(5)}, ${point?.longitude.toStringAsFixed(5)}',
      ),
      const SizedBox(height: 12),
      for (final entry in observations.entries)
        ListTile(title: Text(entry.key), subtitle: Text(entry.value)),
      Text(photo == null ? 'No evidence photo' : 'One evidence photo attached'),
      const SizedBox(height: 16),
      const Text(
        'Your submission will be pending review. It will not appear as verified accessibility information.',
      ),
    ],
  );

  Widget _confirmationStep() => Column(
    children: [
      const Icon(Icons.mark_email_read_outlined, size: 64),
      const SizedBox(height: 16),
      const Text('Your venue submission is pending review.'),
      const SizedBox(height: 8),
      SelectableText('Tracking ID: $trackingId'),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Done'),
      ),
    ],
  );

  static String? _required(String? value) =>
      value == null || value.trim().isEmpty
      ? 'Please complete this field.'
      : null;
}
