import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Tells the app whether someone is currently logged in or logged out
  Stream<User?> get authStateChanges => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  // 1. Sign up a new user and save their profile to Firestore
  Future<String?> registerUser({
    required String name,
    required String email,
    required String studentId,
    required String password,
  }) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      UserModel newUser = UserModel(
        uid: result.user!.uid,
        name: name.trim(),
        email: email.trim(),
        studentId: studentId.trim(),
      );

      await _firestore
          .collection('users')
          .doc(result.user!.uid)
          .set(newUser.toMap());

      return null; // null means no error (success)
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Registration failed.';
    } catch (e) {
      return 'Something went wrong. Please try again.';
    }
  }

  // 2. Log in an existing user
  Future<String?> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null; // null means no error (success)
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Login failed.';
    } catch (e) {
      return 'Something went wrong. Please try again.';
    }
  }

  // 3. Log out
  Future<void> signOut() async {
    await _auth.signOut();
  }
}