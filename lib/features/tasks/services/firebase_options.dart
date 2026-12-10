import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Este app foi configurado apenas para Android e iOS.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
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

  static String _requireEnv(String keyName) {
    final value = dotenv.env[keyName]?.trim() ?? '';
    if (value.isEmpty) {
      throw StateError(
        'Configuração do Firebase ausente: preencha $keyName no arquivo .env.',
      );
    }
    return value;
  }

  static FirebaseOptions get android => FirebaseOptions(
    apiKey: _requireEnv('FIREBASE_API_KEY_ANDROID'),
    appId: _requireEnv('FIREBASE_APP_ID_ANDROID'),
    messagingSenderId: _requireEnv('FIREBASE_MESSAGING_SENDER_ID'),
    projectId: _requireEnv('FIREBASE_PROJECT_ID'),
    storageBucket: _requireEnv('FIREBASE_STORAGE_BUCKET'),
  );

  static FirebaseOptions get ios => FirebaseOptions(
    apiKey: _requireEnv('FIREBASE_API_KEY_IOS'),
    appId: _requireEnv('FIREBASE_APP_ID_IOS'),
    messagingSenderId: _requireEnv('FIREBASE_MESSAGING_SENDER_ID'),
    projectId: _requireEnv('FIREBASE_PROJECT_ID'),
    storageBucket: _requireEnv('FIREBASE_STORAGE_BUCKET'),
    iosBundleId: _requireEnv('FIREBASE_IOS_BUNDLE_ID'),
  );
}
