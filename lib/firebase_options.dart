import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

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
      case TargetPlatform.macOS:
        return ios; // macOS는 iOS와 동일하게 사용
      case TargetPlatform.windows:
      case TargetPlatform.linux:
        return android; // Windows/Linux는 테스트용
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // Android 앱 옵션
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDMK0oWsqZ8dg6r8QkIw4RAKNliUm-B4d0',
    appId: '1:416895524762:android:13270ea0ec950a0de86423',
    messagingSenderId: '416895524762',
    projectId: 'kingexam',
    storageBucket: 'kingexam.firebasestorage.app',
  );

  // iOS / macOS 앱 옵션
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCDWE-IqSEpkZ807O2YMFPwpEc9EzqRTrw',
    appId: '1:416895524762:ios:2e224b96157b4be8e86423',
    messagingSenderId: '416895524762',
    projectId: 'kingexam',
    storageBucket: 'kingexam.firebasestorage.app',
    iosBundleId: 'com.example.kingexam',
    androidClientId: '',
    iosClientId: '',
  );

  // Web 앱 옵션
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCDWE-IqSEpkZ807O2YMFPwpEc9EzqRTrw',
    appId: '1:416895524762:web:8db80d0806aee965e86423',
    messagingSenderId: '416895524762',
    projectId: 'kingexam',
    storageBucket: 'kingexam.firebasestorage.app',
  );
}
