// Generated from the existing android/app/google-services.json.
// This file is Android-only because the project on disk only has an android/ folder.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are only configured for Android.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA0DowfLdmfLxA98h4aIaDyi8NUGhd5EGU',
    appId: '1:737811383840:android:c66b86d8d279ccddfd9e45',
    messagingSenderId: '737811383840',
    projectId: 'sahety-ba784',
    storageBucket: 'sahety-ba784.firebasestorage.app',
  );
}
