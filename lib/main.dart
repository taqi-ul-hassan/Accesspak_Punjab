import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import 'localization.dart';
import 'app/browser_initial_location_stub.dart'
    if (dart.library.js_interop) 'app/browser_initial_location_web.dart';

import 'features/directory/domain/observation.dart';
import 'app/navigation.dart';
import 'app/theme.dart';
import 'features/directory/data/local_directory.dart';
import 'features/directory/domain/checklists.dart';
import 'features/discovery/discovery_state.dart';
import 'features/cloud/firebase_runtime.dart';
import 'features/auth/auth_repository.dart';
import 'features/auth/auth_screens.dart';
import 'features/onboarding/onboarding_flow.dart';
import 'features/directory/data/venue_repository.dart';
import 'features/directory/domain/venue.dart';
import 'features/venues/venue_sections.dart';
import 'features/discovery/category_nearby_screens.dart';
import 'features/contribute/contribution_journey.dart';
import 'features/location/location_service.dart';
import 'features/community/community_flows.dart';
import 'features/community/local_community_repository.dart';
import 'features/profile/profile_flows.dart';
import 'features/business/business_workflow.dart';
import 'features/business/firestore_business_repository.dart';
import 'features/admin/admin_dashboard.dart';
import 'features/admin/firestore_admin_repository.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

export 'app/navigation.dart';
export 'app/theme.dart';
export 'features/directory/data/local_directory.dart';
export 'features/directory/domain/checklists.dart';
part 'shared/venue_widgets.dart';
part 'app/shell.dart';
part 'shared/page_frame.dart';
part 'features/saved/saved_screen.dart';
part 'features/reports/review_screen.dart';
part 'features/venues/gallery.dart';
part 'features/discovery/filters.dart';
part 'features/venues/add_place.dart';
part 'features/settings/settings.dart';
part 'features/backup/backup_screen.dart';
part 'features/settings/help.dart';
part 'features/reports/reports_screen.dart';
part 'features/map/map_screen.dart';
part 'features/venues/venues_screen.dart';
part 'features/discovery/discovery_screen.dart';
part 'features/contribute/contribute_screen.dart';
part 'features/community/community_screen.dart';
part 'features/profile/profile_screen.dart';

final venueRepositoryProvider = Provider<VenueRepository>(
  (ref) => LocalVenueRepository(() => Db.places),
);

Future<String> saveVenueContribution(VenueContributionDraft draft) async {
  final id = 'place-${DateTime.now().microsecondsSinceEpoch}';
  final existing = (Db.box.get('venueContributions', defaultValue: []) as List)
      .map((item) => Map<String, dynamic>.from(item as Map))
      .toList();
  existing.add({
    'id': id,
    'name': draft.name,
    'category': draft.category,
    'address': draft.address,
    'city': draft.city,
    'lat': draft.location.latitude,
    'lng': draft.location.longitude,
    'locationSource': draft.locationSource,
    'observations': draft.observations,
    'photoData': draft.photoBytes == null
        ? null
        : base64Encode(draft.photoBytes!),
    'state': 'pending',
    'createdAt': DateTime.now().toUtc().toIso8601String(),
  });
  await Db.box.put('venueContributions', existing);
  return id;
}

LocalCommunityRepository get localCommunity => LocalCommunityRepository(Db.box);

List<Map<String, dynamic>> readLocalReviews() => localCommunity.reviews;

List<Map<String, dynamic>> readPlaceSubmissions() =>
    (Db.box.get('venueContributions', defaultValue: []) as List)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();

Future<String> saveCommunityReview(String venueId, String body) async {
  final venue = Db.places.where((p) => p['id'] == venueId).firstOrNull;
  if (venue == null) throw const FormatException('Place not found.');
  return localCommunity.submitReview(venueId, venue['name'] as String, body);
}

void main() async {
  final initialBrowserLocation = browserInitialLocation();
  if (kIsWeb) usePathUrlStrategy();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ProviderScope(
      child: AccessPakBootstrap(initialBrowserLocation: initialBrowserLocation),
    ),
  );
}

class AccessPakBootstrap extends StatefulWidget {
  const AccessPakBootstrap({super.key, this.initialBrowserLocation});
  final String? initialBrowserLocation;

  @override
  State<AccessPakBootstrap> createState() => _AccessPakBootstrapState();
}

class _AccessPakBootstrapState extends State<AccessPakBootstrap> {
  String _startupStatus = 'Starting local storage';
  late final Future<void> _ready;

  @override
  void initState() {
    super.initState();
    _ready = _initialize();
  }

  Future<void> _initialize() async {
    await Hive.initFlutter();
    if (mounted) setState(() => _startupStatus = 'Loading saved places');
    await Db.start();
    await FirebaseRuntime.initialize();
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<void>(
    future: _ready,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return MaterialApp(
          title: 'AccessPak Punjab',
          home: Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.error_outline, size: 36, color: green),
                      const SizedBox(height: 16),
                      const Text(
                        'AccessPak could not start',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'The local place directory could not be opened. Restart the app to try again.',
                      ),
                      const SizedBox(height: 12),
                      SelectableText('${snapshot.error}'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
      if (snapshot.connectionState != ConnectionState.done) {
        return MaterialApp(
          title: 'AccessPak Punjab',
          home: Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: green),
                  SizedBox(height: 18),
                  Text(_startupStatus),
                ],
              ),
            ),
          ),
        );
      }
      return AccessPak(initialBrowserLocation: widget.initialBrowserLocation);
    },
  );
}

class AccessPak extends StatefulWidget {
  const AccessPak({super.key, this.initialBrowserLocation});
  final String? initialBrowserLocation;
  @override
  State<AccessPak> createState() => _AccessPak();
}

class _AccessPak extends State<AccessPak> {
  bool urdu = Db.box.get('urdu', defaultValue: false) as bool;
  bool entered = Db.box.get('onboardingDone', defaultValue: false) as bool;
  String? pendingDeepLink;

  late final AuthRepository auth = FirebaseRuntime.mode == CloudMode.localOnly
      ? UnconfiguredAuthRepository()
      : FirebaseAccountRepository(FirebaseAuth.instance);

  late final GoRouter router = GoRouter(
    initialLocation:
        widget.initialBrowserLocation ?? (entered ? '/' : '/welcome'),
    routes: [
      GoRoute(
        path: '/welcome',
        builder: (context, state) => OnboardingFlow(
          auth: auth,
          onGuest: enterDirectory,
          onAuthenticated: enterDirectory,
          onLanguageChanged: selectLanguage,
        ),
      ),
      GoRoute(path: '/', builder: (context, state) => const HomeShell()),
      GoRoute(path: '/places', builder: (context, state) => const Explore()),
      GoRoute(
        path: '/venue/:id',
        builder: (context, state) => Details(state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/business',
        builder: (context, state) => FirebaseRuntime.mode == CloudMode.localOnly
            ? const Scaffold(
                body: Center(
                  child: Text(
                    'Business accounts require a configured cloud service.',
                  ),
                ),
              )
            : BusinessDashboardScreen(
                repository: FirestoreBusinessWorkflowRepository(
                  auth: FirebaseAuth.instance,
                  firestore: FirebaseFirestore.instance,
                ),
                venues: Db.places
                    .map(
                      (place) => BusinessVenue(
                        place['id'] as String,
                        place['name'] as String,
                        place['city'] as String? ?? '',
                        checklistFor(place),
                      ),
                    )
                    .toList(growable: false),
              ),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => FirebaseRuntime.mode == CloudMode.localOnly
            ? const Scaffold(
                body: Center(
                  child: Text(
                    'Administration requires a configured cloud service.',
                  ),
                ),
              )
            : AdminDashboard(
                repository: FirestoreAdminRepository(
                  auth: FirebaseAuth.instance,
                  firestore: FirebaseFirestore.instance,
                ),
              ),
      ),
    ],
    redirect: (context, state) {
      if (!entered && state.matchedLocation != '/welcome') {
        pendingDeepLink = state.uri.toString();
        return '/welcome';
      }
      if (entered && state.matchedLocation == '/welcome') return '/';
      return null;
    },
  );

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  void enterDirectory() {
    Db.box.put('onboardingDone', true);
    setState(() => entered = true);
    final destination = pendingDeepLink ?? '/';
    pendingDeepLink = null;
    router.go(destination);
  }

  void selectLanguage(String language) {
    final nextUrdu = language == 'Urdu';
    Db.box.put('urdu', nextUrdu);
    setState(() => urdu = nextUrdu);
  }

  @override
  Widget build(BuildContext c) => Local(
    urdu: urdu,
    toggle: () {
      Db.box.put('urdu', !urdu);
      setState(() => urdu = !urdu);
    },
    child: ValueListenableBuilder<Box>(
      valueListenable: Db.box.listenable(),
      builder: (context, box, _) => MaterialApp.router(
        title: 'AccessPak Punjab',
        debugShowCheckedModeBanner: false,
        theme: accessPakTheme(box.get('dark', defaultValue: false) == true),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
              (box.get('textScale', defaultValue: 1.0) as num).toDouble(),
            ),
          ),
          child: Directionality(
            textDirection: urdu ? TextDirection.rtl : TextDirection.ltr,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 780),
                child: child!,
              ),
            ),
          ),
        ),
        routerConfig: router,
      ),
    ),
  );
}
