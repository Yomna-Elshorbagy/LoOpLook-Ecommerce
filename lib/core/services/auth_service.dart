import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  //==> for user login and signup
  final FirebaseAuth _auth = FirebaseAuth.instance;
  //==> to save user profile
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  //==> current user
  User? get currentUser => _auth.currentUser;

  //==> signup
  Future<User> signup(String name, String email, String password) async {
    try {
      final result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      final user = result.user!;
      //==> set display name in Firebase Auth
      await user.updateDisplayName(name);

      //==> save user data in Firestore
      await _db.collection("users").doc(user.uid).set({
        "uid": user.uid,
        "name": name.trim(),
        "email": email.trim(),
        "createdAt": DateTime.now(),
      });

      return user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  //==> login
  Future<User> login(String email, String password) async {
    try {
      final result = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return result.user!;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    }
  }

  //==> logout
  Future<void> signOut() async {
    await _auth.signOut();
  }

  //==> error handling
  String _handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'This email is not registered.';
      case 'wrong-password':
        return 'Incorrect password.';
      case 'weak-password':
        return 'The password is too weak.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'invalid-email':
        return 'Invalid email format.';
      case 'too-many-requests':
        return 'Too many attempts, please try again later.';
      default:
        return 'Something went wrong: ${e.message}';
    }
  }
}
