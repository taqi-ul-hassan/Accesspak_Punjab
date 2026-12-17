import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Firebase's public client configuration for the existing AccessPak project.
/// Android uses the matching native values in android/app/google-services.json.
class DefaultFirebaseOptions {
  static FirebaseOptions get web {
    if (!kIsWeb) {
      throw UnsupportedError('Web Firebase options are only for web builds.');
    }
    return const FirebaseOptions(
      apiKey: 'AIzaSyBFzwYNyotU-sJ67aL-7tqmWMW_-zx2aCo',
      appId: '1:434399630631:web:8418a505a0d0264c90c502',
      messagingSenderId: '434399630631',
      projectId: 'accesspak',
      authDomain: 'accesspak.firebaseapp.com',
      storageBucket: 'accesspak.firebasestorage.app',
    );
  }
}
