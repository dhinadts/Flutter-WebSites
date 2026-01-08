import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  //  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  /// auth state stream (PERSISTENT)
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<User?> signIn(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return result.user;
  }
  // ---------------- EMAIL ----------------

  Future<UserCredential> signInWithEmail(String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      }
      rethrow;
    }
  }

  // ---------------- PHONE (WEB) ----------------

  Future<ConfirmationResult> sendOtpWeb(String phoneNumber) async {
    return await _auth.signInWithPhoneNumber(phoneNumber);
  }

  Future<UserCredential> verifyOtpWeb({
    required ConfirmationResult confirmationResult,
    required String smsCode,
  }) async {
    return await confirmationResult.confirm(smsCode);
  }

  // ---------------- SIGN OUT ----------------

  Future<void> signOut() async {
    await _auth.signOut();
  }
}
