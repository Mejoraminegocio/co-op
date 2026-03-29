import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD6eFeIhiMG4dM0c5788_bS2QmG75KOe-E",
            authDomain: "collaborative-ownership.firebaseapp.com",
            projectId: "collaborative-ownership",
            storageBucket: "collaborative-ownership.firebasestorage.app",
            messagingSenderId: "319114494562",
            appId: "1:319114494562:web:79155a3558213f7d39c73b"));
  } else {
    await Firebase.initializeApp();
  }
}
