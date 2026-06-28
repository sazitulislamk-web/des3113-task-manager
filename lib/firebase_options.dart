import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Minimal stub for `DefaultFirebaseOptions` so the app compiles
/// Replace the placeholder values with your real Firebase config.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    return defaultOptions;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'REPLACE_WITH_YOUR_API_KEY',
    authDomain: '',
    projectId: 'REPLACE_PROJECT_ID',
    storageBucket: '',
    messagingSenderId: 'REPLACE_SENDER_ID',
    appId: 'REPLACE_APP_ID',
  );

  static const FirebaseOptions defaultOptions = FirebaseOptions(
    apiKey: 'REPLACE_WITH_YOUR_API_KEY',
    appId: 'REPLACE_APP_ID',
    messagingSenderId: 'REPLACE_SENDER_ID',
    projectId: 'REPLACE_PROJECT_ID',
  );
}
