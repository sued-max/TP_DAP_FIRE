import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBZ32I6aQwMu7XL2a0Li57U1rS2HclDDj8',
    appId: '1:514444061667:web:9783736bbbb2e7e17eced6',
    messagingSenderId: '514444061667',
    projectId: 'juansa-12345',
    authDomain: 'juansa-12345.firebaseapp.com',
    storageBucket: 'G-P7XS71NM9S',
  );
}