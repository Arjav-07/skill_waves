import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInProvider extends ChangeNotifier {
  // ✅ Use named parameters for scopes (recommended)
  final GoogleSignIn googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      // Add more scopes if needed
    ],
  );

  GoogleSignInAccount? _user;
  GoogleSignInAccount? get user => _user;

  /// 🔹 Sign in with Google
  Future<void> googleLogin() async {
    try {
      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return; // User canceled
      _user = googleUser;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);
      notifyListeners();
    } catch (e) {
      debugPrint('Google sign-in error: $e');
      rethrow; // optional: show SnackBar in UI
    }
  }

  /// 🔹 Sign out from Google & Firebase
  Future<void> logout() async {
    await googleSignIn.disconnect();
    await FirebaseAuth.instance.signOut();
    _user = null;
    notifyListeners();
  }

  /// 🔹 Check if user is currently signed in
  bool get isSignedIn => FirebaseAuth.instance.currentUser != null;
}
