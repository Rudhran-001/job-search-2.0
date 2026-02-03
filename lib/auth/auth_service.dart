import 'package:firebase_auth/firebase_auth.dart';
import '../auth/core/constants.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> adminLogin({
    required String email,
    required String password,
  }) async {
    // Admin email check
    if (email.trim().toLowerCase() != ADMIN_EMAIL) {
      throw FirebaseAuthException(
        code: 'not-admin',
        message: 'You are not authorized as admin',
      );
    }

    // Firebase login
    UserCredential userCredential =
        await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return userCredential.user;
  }
}
