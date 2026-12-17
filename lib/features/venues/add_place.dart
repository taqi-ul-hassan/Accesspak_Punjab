part of '../../main.dart';

class AddPlaceScreen extends StatefulWidget {
  const AddPlaceScreen({super.key});
  @override
  State<AddPlaceScreen> createState() => _AddPlaceState();
}

class _AddPlaceState extends State<AddPlaceScreen> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController(),
      address = TextEditingController(),
      source = TextEditingController();
  String category = 'Hospital';
  String facilityProfile = 'hospital';
  LatLng point = const LatLng(30.673, 73.102);
  bool busy = false;
  @override
  void dispose() {
    name.dispose();
    address.dispose();
    source.dispose();
    super.dispose();
  }

  Future<void> save() async {
    if (!form.currentState!.validate()) return;
    setState(() => busy = true);
    try {
      final places = Db.places;
      if (places.any(
        (p) =>
            p['name'].toString().toLowerCase() ==
            name.text.trim().toLowerCase(),
      )) {
        throw const FormatException('This place already exists.');
      }
      places.add({
        'id': 'p${DateTime.now().microsecondsSinceEpoch}',
        'name': name.text.trim(),
        'category': category,
        'facilityProfile': facilityProfile,
        'address': address.text.trim(),
        'source': source.text.trim(),
        'url': '',
        'checked': DateTime.now().toIso8601String().split('T').first,
        'lat': point.latitude,
        'lng': point.longitude,
        'facilities': unknown(facilityProfile),
      });
      await Db.save('places', places);
      if (mounted) {
        Navigator.pop(context);
        message(
          context,
          'Place added. You can now submit facility observations.',
        );
      }
    } catch (error) {
      if (mounted) message(context, 'Could not add place. $error');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Add a place')),
    body: Form(
      key: form,
      child: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Text(
            'Put a useful place on the map',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 18),
          TextFormField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Place name'),
            validator: requiredValue,
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField(
            initialValue: category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: venueCategoryProfiles.keys
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) => setState(() {
              category = v!;
              facilityProfile = venueCategoryProfiles[v]!;
            }),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: address,
            decoration: const InputDecoration(labelText: 'Street address'),
            validator: requiredValue,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: source,
            decoration: const InputDecoration(
              labelText: 'Location source',
              hintText: 'Official website or your observation',
            ),
            validator: requiredValue,
          ),
          const SizedBox(height: 20),
          const Text('Tap the map to position the pin.'),
          const SizedBox(height: 10),
          SizedBox(
            height: 270,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: point,
                  initialZoom: 13,
                  onTap: (_, location) => setState(() => point = location),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'pk.accesspak.punjab',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: point,
                        child: const Icon(
                          Icons.location_on,
                          color: green,
                          size: 42,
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
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              '${point.latitude.toStringAsFixed(5)}, ${point.longitude.toStringAsFixed(5)}',
            ),
          ),
          FilledButton(
            onPressed: busy ? null : save,
            child: const Text('Save place'),
          ),
        ],
      ),
    ),
  );
}

String? requiredValue(String? value) => value == null || value.trim().isEmpty
    ? 'Please complete this field.'
    : null;
