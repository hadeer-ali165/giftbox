import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web is not supported for GiftBox push.');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'Firebase is not configured for $defaultTargetPlatform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDdW5vjZSV0_43N7LWorOgdIIw9SzLcksI',
    appId: '1:1081216650183:android:dc6760d141067c2103a7e2',
    messagingSenderId: '1081216650183',
    projectId: 'giftbox-38c6e',
    storageBucket: 'giftbox-38c6e.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDdW5vjZSV0_43N7LWorOgdIIw9SzLcksI',
    appId: '1:1081216650183:android:dc6760d141067c2103a7e2',
    messagingSenderId: '1081216650183',
    projectId: 'giftbox-38c6e',
    storageBucket: 'giftbox-38c6e.firebasestorage.app',
    iosBundleId: 'com.giftbox.giftBox',
  );
}
