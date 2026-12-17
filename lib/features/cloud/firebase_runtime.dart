import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';

enum CloudMode { localOnly, emulator, configuredProject }

/// Cloud services are opt-in so the bundled directory works without a backend.
/// Use ACCESSPAK_CLOUD_MODE=emulator for development. The configured project
/// mode is reserved for an explicitly authorized deployment environment.
class FirebaseRuntime {
  FirebaseRuntime._();

  static const _mode = String.fromEnvironment(
    'ACCESSPAK_CLOUD_MODE',
    defaultValue: 'local',
  );

  static CloudMode get mode => switch (_mode) {
    'emulator' => CloudMode.emulator,
    'configured' => CloudMode.configuredProject,
    _ => CloudMode.localOnly,
  };

  static Future<bool> initialize() async {
    if (mode == CloudMode.localOnly) return false;
    if (!kIsWeb && defaultTargetPlatform != TargetPlatform.android) {
      throw UnsupportedError(
        'Cloud mode is configured for web and Android only.',
      );
    }
    if (kIsWeb) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.web);
    } else {
      await Firebase.initializeApp();
    }
    if (mode == CloudMode.emulator) {
      final host = !kIsWeb && defaultTargetPlatform == TargetPlatform.android
          ? '10.0.2.2'
          : '127.0.0.1';
      await FirebaseAuth.instance.useAuthEmulator(host, 9099);
      FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);
      await FirebaseStorage.instance.useStorageEmulator(host, 9199);
    }
    return true;
  }
}
