import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:accesspak_punjab/main.dart';
import 'package:accesspak_punjab/localization.dart';

Future<void> pumpDashboard(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      child: Local(
        urdu: false,
        toggle: () {},
        child: const MaterialApp(home: HomeShell()),
      ),
    ),
  );
  await tester.tap(find.byTooltip('Open list'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  late String hospitalId;
  late List<Map<String, dynamic>> testPlaces;
  setUpAll(() async {
    await Hive.openBox('accesspak', bytes: Uint8List(0));
    await Db.start();
    testPlaces = Db.places;
    hospitalId =
        testPlaces.firstWhere(
              (p) => p['name'] == 'Sahiwal Teaching Hospital',
            )['id']
            as String;
  });
  setUp(() async {
    await Db.box.put('snapshot', {
      'places': testPlaces,
      'reports': <dynamic>[],
    });
    await Db.box.put('saved', <String>[]);
    await Db.box.put('urdu', false);
    await Db.box.put('dark', false);
    await Db.box.put('textScale', 1.0);
  });
  tearDownAll(() async {
    await Hive.close();
  });
  testWidgets('unknown deep-linked place shows a recovery screen', (
    tester,
  ) async {
    await tester.pumpWidget(
      Local(
        urdu: false,
        toggle: () {},
        child: const MaterialApp(home: Details('missing-place')),
      ),
    );
    await tester.pump();
    expect(
      find.text('This place is not in the current directory.'),
      findsOneWidget,
    );
  });
  testWidgets('startup retains the browser venue path', (tester) async {
    await Db.box.put('onboardingDone', true);
    await tester.pumpWidget(
      const ProviderScope(
        child: AccessPak(initialBrowserLocation: '/venue/missing-place'),
      ),
    );
    await tester.pump();
    expect(
      find.text('This place is not in the current directory.'),
      findsOneWidget,
    );
  });
  testWidgets('map controls fit a narrow phone', (tester) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        child: Local(
          urdu: false,
          toggle: () {},
          child: const MaterialApp(home: HomeShell()),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('© OpenStreetMap contributors'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
  testWidgets('search filters documented pilot places', (tester) async {
    tester.view.physicalSize = const Size(430, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await pumpDashboard(tester);
    expect(find.text('Sahiwal Teaching Hospital'), findsWidgets);
    await tester.enterText(
      find.descendant(
        of: find.byType(Explore),
        matching: find.byType(TextField),
      ),
      'University',
    );
    await tester.pump();
    expect(
      find.descendant(
        of: find.byType(Explore),
        matching: find.text('Sahiwal Teaching Hospital'),
      ),
      findsNothing,
    );
    expect(
      find.descendant(
        of: find.byType(Explore),
        matching: find.text('University of Sahiwal'),
      ),
      findsOneWidget,
    );
  });
  testWidgets('map search updates markers and result cards together', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        child: Local(
          urdu: false,
          toggle: () {},
          child: const MaterialApp(home: HomeShell()),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'Sahiwal Teaching Hospital');
    await tester.pump();
    expect(find.text('1 places'), findsOneWidget);
    expect(find.byTooltip('Select Sahiwal Teaching Hospital'), findsOneWidget);
    expect(find.text('Sahiwal Teaching Hospital'), findsWidgets);
    await tester.tap(find.byTooltip('Open list'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    final search = tester.widget<TextField>(
      find.descendant(
        of: find.byType(Explore),
        matching: find.byType(TextField),
      ),
    );
    expect(search.controller?.text, 'Sahiwal Teaching Hospital');
    expect(find.text('1 results'), findsOneWidget);
  });
  testWidgets('five destinations open local community and profile data', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: Local(
          urdu: false,
          toggle: () {},
          child: const MaterialApp(home: HomeShell()),
        ),
      ),
    );
    expect(find.byType(NavigationDestination), findsNWidgets(5));
    await tester.tap(find.text('Contribute'));
    await tester.pump();
    expect(find.text('My reports'), findsOneWidget);
    await tester.tap(find.text('Community'));
    await tester.pump();
    expect(find.text('Local mapping activity'), findsOneWidget);
    await tester.tap(find.text('Profile'));
    await tester.pump();
    expect(find.text('Your AccessPak'), findsOneWidget);
  });
  testWidgets('first launch offers onboarding and enters guest directory', (
    tester,
  ) async {
    await Db.box.put('onboardingDone', false);
    await tester.pumpWidget(const ProviderScope(child: AccessPak()));
    await tester.pump();
    expect(find.text('Find places for your visit'), findsOneWidget);
    await tester.tap(find.text('Continue as guest'));
    await tester.pump();
    expect(find.byType(HomeShell), findsOneWidget);
    expect(Db.box.get('onboardingDone'), true);
  });
  testWidgets('bookmarks persist across navigation at phone width', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await pumpDashboard(tester);
    await tester.enterText(
      find.descendant(
        of: find.byType(Explore),
        matching: find.byType(TextField),
      ),
      'Sahiwal Teaching Hospital',
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byTooltip('Save place').first);
    await tester.tap(find.byTooltip('Save place').first);
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('Sahiwal Teaching Hospital'), findsOneWidget);
    expect(savedIds, contains(hospitalId));
  });
  testWidgets('review approval updates facility and report together', (
    tester,
  ) async {
    await tester.runAsync(
      () => Db.save('reports', [
        {
          'id': 'test-report',
          'placeId': hospitalId,
          'facility': 'Ramp',
          'status': 'Confirmed available',
          'notes': 'Ramp at the main entrance',
          'source': 'Field inspection',
          'date': '2026-11-11',
          'state': 'pending',
        },
      ]),
    );
    await pumpDashboard(tester);
    final context = tester.element(find.byType(Explore));
    open(context, const ReportDetailsScreen(id: 'test-report', review: true));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.ensureVisible(find.text('Approve and update place'));
    await tester.tap(find.text('Approve and update place'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(Db.reports.single['state'], 'approved');
    expect(
      (Db.places.first['facilities'] as Map)['Ramp']['status'],
      'Confirmed available',
    );
    expect(
      (Db.places.first['facilities'] as Map)['Ramp']['source'],
      'Field inspection',
    );
  });
  test(
    'seed scenarios stay unknown and a field observation survives restart',
    () async {
      final places = Db.places;
      final place = places.firstWhere(
        (p) => (p['facilities'] as Map).values.any(
          (f) => f['sampleScenario'] == true,
        ),
      );
      final facts = Map<String, dynamic>.from(place['facilities'] as Map);
      final key = facts.keys.firstWhere(
        (key) => facts[key]['sampleScenario'] == true,
      );
      expect(facts[key]['status'], 'Needs verification');
      facts[key] = {
        'status': 'Confirmed available',
        'source': 'Field inspection',
        'date': '2026-12-15',
        'reportId': 'test',
      };
      place['facilities'] = facts;
      await Db.save('places', places);
      await Db.start();
      final reloaded = Db.places.firstWhere((p) => p['id'] == place['id']);
      expect(reloaded['facilities'][key]['reportId'], 'test');
      expect(reloaded['facilities'][key]['status'], 'Confirmed available');
    },
  );
  test('backup validation rejects orphan reports', () {
    expect(
      () => validateBackup({
        'version': 1,
        'places': testPlaces,
        'reports': [
          {'id': 'r', 'placeId': 'missing'},
        ],
        'saved': [],
      }),
      throwsFormatException,
    );
  });
  test('backup preserves photo bytes and bookmarks', () {
    final data = validateBackup({
      'version': 1,
      'places': testPlaces,
      'reports': [
        {
          'id': 'r',
          'placeId': hospitalId,
          'facility': 'Ramp',
          'status': 'Confirmed available',
          'notes': 'Entrance ramp',
          'source': 'Observation',
          'date': '2026-11-11',
          'state': 'pending',
          'photoData': 'AQID',
        },
      ],
      'saved': [hospitalId],
    });
    expect(data['reports'][0]['photoData'], 'AQID');
    expect(data['saved'], [hospitalId]);
  });
  test(
    'backup preserves pending place submissions without publishing them',
    () {
      final data = validateBackup({
        'version': 1,
        'places': testPlaces,
        'reports': [],
        'saved': [],
        'venueContributions': [
          {
            'id': 'submission-1',
            'name': 'New place',
            'category': 'Hospital',
            'city': 'Sahiwal',
            'address': 'Main road',
            'locationSource': 'Field visit',
            'lat': 30.6,
            'lng': 73.1,
            'state': 'pending',
            'observations': {'Ramp': 'available'},
            'photoData': 'AQID',
          },
        ],
      });
      expect(data['venueContributions'][0]['state'], 'pending');
      expect(data['venueContributions'][0]['photoData'], 'AQID');
    },
  );
}
