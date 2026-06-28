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
    apiKey: 'AIzaSyAvMRHgFIgPwhm2eWGc-SbxnzIR1HySQdo',
    authDomain: 'my-task-manager-12a56.firebaseapp.com',
    projectId: 'my-task-manager-12a56',
    storageBucket: 'my-task-manager-12a56.firebasestorage.app',
    messagingSenderId: '571580233737',
    appId: '1:571580233737:web:9d1876027563fdd58520d8',
  );

  static const FirebaseOptions defaultOptions = FirebaseOptions(
    apiKey: 'AIzaSyAvMRHgFIgPwhm2eWGc-SbxnzIR1HySQdo',
    appId: '1:571580233737:web:9d1876027563fdd58520d8',
    messagingSenderId: '571580233737',
    projectId: 'my-task-manager-12a56',
  );
}
