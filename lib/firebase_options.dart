// Firebase configuration for the existing MediFind Firebase project.
// These values identify Firebase apps and are safe to include in client code.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'Firebase is not configured for Linux. Add a Linux Firebase app '
          'to project medifind-96228 before running on Linux.',
        );
      case TargetPlatform.fuchsia:
        throw UnsupportedError(
          'Firebase is not configured for Fuchsia.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDCqJgHKxieTkkZ-UiNdX3lPD4RGi2u1t4',
    appId: '1:717883691278:android:ecb7655813b3c9ee82875f',
    messagingSenderId: '717883691278',
    projectId: 'medifind-96228',
    storageBucket: 'medifind-96228.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDCqJgHKxieTkkZ-UiNdX3lPD4RGi2u1t4',
    appId: '1:717883691278:ios:bd8c6feb20d2a18f82875f',
    messagingSenderId: '717883691278',
    projectId: 'medifind-96228',
    storageBucket: 'medifind-96228.firebasestorage.app',
    iosBundleId: 'com.example.medifind',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDCqJgHKxieTkkZ-UiNdX3lPD4RGi2u1t4',
    appId: '1:717883691278:ios:bd8c6feb20d2a18f82875f',
    messagingSenderId: '717883691278',
    projectId: 'medifind-96228',
    storageBucket: 'medifind-96228.firebasestorage.app',
    iosBundleId: 'com.example.medifind',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDCqJgHKxieTkkZ-UiNdX3lPD4RGi2u1t4',
    appId: '1:717883691278:web:24d692d66a0129e282875f',
    messagingSenderId: '717883691278',
    projectId: 'medifind-96228',
    authDomain: 'medifind-96228.firebaseapp.com',
    storageBucket: 'medifind-96228.firebasestorage.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDCqJgHKxieTkkZ-UiNdX3lPD4RGi2u1t4',
    appId: '1:717883691278:web:0cdb2287f4cff0ce82875f',
    messagingSenderId: '717883691278',
    projectId: 'medifind-96228',
    authDomain: 'medifind-96228.firebaseapp.com',
    storageBucket: 'medifind-96228.firebasestorage.app',
  );
}
