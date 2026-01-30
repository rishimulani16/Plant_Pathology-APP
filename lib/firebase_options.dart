import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCDJiCAMLWI3Sdg-T-qd7DKSaOV75oIZYo',
    appId: '1:853799840972:android:c1a70c616d10ec6773a669',
    messagingSenderId: '853799840972',
    projectId: 'plant-disease-detector-4e16a',
    storageBucket: 'plant-disease-detector-4e16a.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCDJiCAMLWI3Sdg-T-qd7DKSaOV75oIZYo',
    appId: '1:853799840972:ios:c1a70c616d10ec6773a669',
    messagingSenderId: '853799840972',
    projectId: 'plant-disease-detector-4e16a',
    storageBucket: 'plant-disease-detector-4e16a.firebasestorage.app',
    iosBundleId: 'com.example.plantApp',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCDJiCAMLWI3Sdg-T-qd7DKSaOV75oIZYo',
    appId: '1:853799840972:web:c1a70c616d10ec6773a669',
    messagingSenderId: '853799840972',
    projectId: 'plant-disease-detector-4e16a',
    authDomain: 'plant-disease-detector-4e16a.firebaseapp.com',
    storageBucket: 'plant-disease-detector-4e16a.firebasestorage.app',
  );
}
