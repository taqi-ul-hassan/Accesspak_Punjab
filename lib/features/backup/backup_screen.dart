part of '../../main.dart';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});
  @override
  State<BackupScreen> createState() => _BackupState();
}

class _BackupState extends State<BackupScreen> {
  bool busy = false;

  Future<void> export() async {
    setState(() => busy = true);
    try {
      final data = {
        'version': 1,
        'createdAt': DateTime.now().toIso8601String(),
        'places': Db.places,
        'reports': Db.reports,
        'saved': savedIds,
        'venueContributions': Db.box.get(
          'venueContributions',
          defaultValue: [],
        ),
        'communityReviews': readLocalReviews(),
        'localDisplayName': Db.box.get('localDisplayName', defaultValue: ''),
        'preferredFeatures': Db.box.get(
          'preferredFeatures',
          defaultValue: <String>[],
        ),
      };
      final result = await FilePicker.platform.saveFile(
        dialogTitle: 'Save AccessPak backup',
        fileName: 'accesspak-backup.json',
        type: FileType.custom,
        allowedExtensions: ['json'],
        bytes: Uint8List.fromList(utf8.encode(jsonEncode(data))),
      );
      if (mounted && (result != null || kIsWeb)) {
        message(context, 'Backup exported. Keep it in a safe location.');
      }
    } catch (error) {
      if (mounted) message(context, 'Export failed. $error');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> restore() async {
    setState(() => busy = true);
    try {
      final file = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
        withData: true,
      );
      if (file == null) return;
      final bytes = file.files.single.bytes;
      if (bytes == null || bytes.length > 50 * 1024 * 1024) {
        throw const FormatException('Choose a backup smaller than 50 MB.');
      }
      final backup = validateBackup(jsonDecode(utf8.decode(bytes)));
      if (!mounted) return;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Restore this backup?'),
          content: Text(
            'This replaces ${Db.places.length} places and ${Db.reports.length} reports with ${backup['places'].length} places and ${backup['reports'].length} reports. A recovery copy of current records stays on this device.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Restore'),
            ),
          ],
        ),
      );
      if (confirmed != true) return;
      await Db.box.put('recovery', {
        'snapshot': Db.box.get('snapshot'),
        'saved': savedIds,
        'venueContributions': Db.box.get(
          'venueContributions',
          defaultValue: [],
        ),
        'communityReviews': readLocalReviews(),
        'localDisplayName': Db.box.get('localDisplayName', defaultValue: ''),
        'preferredFeatures': Db.box.get(
          'preferredFeatures',
          defaultValue: <String>[],
        ),
      });
      await Db.box.put('snapshot', {
        'places': backup['places'],
        'reports': backup['reports'],
      });
      await Db.box.put('saved', backup['saved']);
      await Db.box.put('venueContributions', backup['venueContributions']);
      await Db.box.put('communityReviews', backup['communityReviews']);
      await Db.box.put('localDisplayName', backup['localDisplayName']);
      await Db.box.put('preferredFeatures', backup['preferredFeatures']);
      if (mounted) message(context, 'Backup restored.');
    } catch (error) {
      if (mounted) message(context, 'Restore failed. $error');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => PageFrame(
    title: 'Backup and restore',
    children: [
      Text(
        'Your records travel with you',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 16),
      Text(
        '${Db.places.length} places\n${Db.reports.length} reports\n${savedIds.length} saved places',
      ),
      const SizedBox(height: 20),
      const Text(
        'Export a JSON backup containing place details, reports, review decisions, bookmarks, and newly attached photos. Store the file privately. Restoring replaces the records on this device.',
      ),
      const SizedBox(height: 24),
      FilledButton.icon(
        onPressed: busy ? null : export,
        icon: const Icon(Icons.download),
        label: const Text('Export backup'),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: busy ? null : restore,
        icon: const Icon(Icons.upload_file),
        label: const Text('Restore backup'),
      ),
      if (busy) const LinearProgressIndicator(),
    ],
  );
}

Map<String, dynamic> validateBackup(dynamic value) {
  if (value is! Map ||
      value['version'] != 1 ||
      value['places'] is! List ||
      value['reports'] is! List ||
      value['saved'] is! List) {
    throw const FormatException('Invalid AccessPak backup.');
  }
  final data = Map<String, dynamic>.from(value);
  final ids = <String>{};
  for (final p in data['places'] as List) {
    if (p is! Map ||
        p['id'] is! String ||
        !ids.add(p['id'] as String) ||
        p['name'] is! String ||
        p['address'] is! String ||
        p['source'] is! String ||
        p['url'] is! String ||
        p['checked'] is! String ||
        p['category'] is! String ||
        p['lat'] is! num ||
        p['lng'] is! num ||
        (p['lat'] as num).abs() > 90 ||
        (p['lng'] as num).abs() > 180 ||
        p['facilities'] is! Map) {
      throw const FormatException('Invalid place record.');
    }
    for (final f in (p['facilities'] as Map).values) {
      if (f is! Map ||
          f['status'] is! String ||
          f['source'] is! String ||
          f['date'] is! String) {
        throw const FormatException('Invalid facility record.');
      }
    }
  }
  final reportIds = <String>{};
  for (final r in data['reports'] as List) {
    if (r is! Map ||
        r['id'] is! String ||
        !reportIds.add(r['id'] as String) ||
        !ids.contains(r['placeId']) ||
        !reportFacilities.contains(r['facility']) ||
        r['status'] is! String ||
        r['notes'] is! String ||
        r['source'] is! String ||
        r['date'] is! String ||
        !['pending', 'approved', 'rejected'].contains(r['state'])) {
      throw const FormatException('Invalid report record.');
    }
    if (r['photoData'] != null) {
      if (r['photoData'] is! String) {
        throw const FormatException('Invalid report photo.');
      }
      try {
        base64Decode(r['photoData'] as String);
      } on FormatException {
        throw const FormatException('Invalid report photo.');
      }
    }
  }
  if ((data['saved'] as List).any((id) => id is! String || !ids.contains(id))) {
    throw const FormatException('Invalid bookmarks.');
  }
  final submissions = data['venueContributions'] ?? const [];
  if (submissions is! List) {
    throw const FormatException('Invalid place submissions.');
  }
  final submissionIds = <String>{};
  for (final submission in submissions) {
    if (submission is! Map ||
        submission['id'] is! String ||
        !submissionIds.add(submission['id'] as String) ||
        submission['name'] is! String ||
        submission['category'] is! String ||
        submission['city'] is! String ||
        submission['address'] is! String ||
        submission['locationSource'] is! String ||
        submission['lat'] is! num ||
        submission['lng'] is! num ||
        (submission['lat'] as num).abs() > 90 ||
        (submission['lng'] as num).abs() > 180 ||
        submission['state'] != 'pending' ||
        submission['observations'] is! Map) {
      throw const FormatException('Invalid place submission.');
    }
    final observations = submission['observations'] as Map;
    if (observations.keys.any((key) => key is! String) ||
        observations.values.any(
          (status) => status != 'available' && status != 'unavailable',
        )) {
      throw const FormatException('Invalid place assessment.');
    }
    final photo = submission['photoData'];
    if (photo != null) {
      if (photo is! String) {
        throw const FormatException('Invalid place photo.');
      }
      try {
        base64Decode(photo);
      } on FormatException {
        throw const FormatException('Invalid place photo.');
      }
    }
  }
  data['venueContributions'] = submissions;
  final reviews = data['communityReviews'] ?? const [];
  if (reviews is! List) throw const FormatException('Invalid reviews.');
  final reviewIds = <String>{};
  for (final review in reviews) {
    if (review is! Map ||
        review['id'] is! String ||
        !reviewIds.add(review['id'] as String) ||
        !ids.contains(review['venueId']) ||
        review['body'] is! String ||
        (review['body'] as String).length < 20 ||
        (review['body'] as String).length > 2000 ||
        !['pending', 'approved', 'rejected'].contains(review['state'])) {
      throw const FormatException('Invalid review record.');
    }
  }
  data['communityReviews'] = reviews;
  final name = data['localDisplayName'] ?? data['localProfileName'] ?? '';
  if (name is! String || name.length > 100) {
    throw const FormatException('Invalid profile name.');
  }
  data['localDisplayName'] = name;
  final preferences = data['preferredFeatures'] ?? const <String>[];
  if (preferences is! List ||
      preferences.any(
        (item) => item is! String || !reportFacilities.contains(item),
      )) {
    throw const FormatException('Invalid accessibility preferences.');
  }
  data['preferredFeatures'] = preferences;
  data['places'] = (data['places'] as List)
      .map((p) => normalizePlace(Map<String, dynamic>.from(p as Map)))
      .toList();
  return data;
}

Map<String, dynamic> normalizePlace(Map<String, dynamic> raw) {
  final place = Map<String, dynamic>.from(raw);
  final profile = facilityProfileFor(place);
  place['facilityProfile'] = profile;
  place['category'] = venueCategoryProfiles.entries
      .firstWhere((entry) => entry.value == profile)
      .key;
  final facts = Map<String, dynamic>.from(
    (place['facilities'] as Map?) ?? const {},
  );
  final defaults = unknown(profile);
  for (final facility in venueChecklists[profile]!) {
    final legacyName = legacyFacilityAliases[profile]?[facility];
    final legacyFact = legacyName == null ? null : facts[legacyName];
    facts.putIfAbsent(
      facility,
      () => legacyFact is Map
          ? Map<String, dynamic>.from(legacyFact)
          : defaults[facility],
    );
  }
  place['facilities'] = facts.map(
    (key, value) =>
        MapEntry(key, FacilityObservation.forDirectory(value as Map)),
  );
  return place;
}
