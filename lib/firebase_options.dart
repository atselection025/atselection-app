// File generated for AT Selection Firebase configuration (project: atselection-app)
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
          'you can reconfigure this by registering an iOS Firebase app.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by registering a macOS Firebase app.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBgOoi0dnYeUYv6L-G8kJp6qOURjSZ8tY4',
    appId: '1:538864608768:web:819d6f11ec5ae5af2f1ae5',
    messagingSenderId: '538864608768',
    projectId: 'atselection-app',
    authDomain: 'atselection-app.firebaseapp.com',
    storageBucket: 'atselection-app.firebasestorage.app',
    measurementId: 'G-TK5XGPY0E1',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyARgqg3LBV4yM7w6Q34nVoPG5M5aCiaHwY',
    appId: '1:538864608768:android:828f662218416bb12f1ae5',
    messagingSenderId: '538864608768',
    projectId: 'atselection-app',
    storageBucket: 'atselection-app.firebasestorage.app',
  );
}
