import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

/// All Firebase Auth calls live here so the screens stay clean.
/// Every method returns null on success, or an error message to show the user.
class AuthService {
  AuthService._();

  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return _message(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  static Future<String?> sendPasswordReset(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return null;
    } on FirebaseAuthException catch (e) {
      return _message(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }

  static Future<void> logout() async {
  try {
    await _initGoogle();
    await GoogleSignIn.instance.signOut();
  } catch (_) {}
  await _auth.signOut();
}
  static String _message(String code) {
    switch (code) {
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'No internet connection.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password is too weak (use at least 6 characters).';
      case 'operation-not-allowed':
        return 'Email/password sign-in is not enabled in Firebase.';
      default:
        return 'Something went wrong ($code).';
    }
  }

  static Future<String?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await credential.user?.updateDisplayName(name.trim());
      return null;
    } on FirebaseAuthException catch (e) {
      return _message(e.code);
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }
 
static const String _serverClientId =
    '611888015845-sjaa3nr3gtrphda0i3n9170rmivhrj2s.apps.googleusercontent.com';
static bool _googleInitialized = false;


static const String cancelled = 'cancelled';

static Future<void> _initGoogle() async {
  if (_googleInitialized) return;
  await GoogleSignIn.instance.initialize(serverClientId: _serverClientId);
  _googleInitialized = true;
}

static Future<String?> signInWithGoogle() async {
  try {
    await _initGoogle();
    final account = await GoogleSignIn.instance.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) {
      return 'Google sign-in failed. Please try again.';
    }
    final credential = GoogleAuthProvider.credential(idToken: idToken);
    await _auth.signInWithCredential(credential);
    return null;
  } on GoogleSignInException catch (e) {
    if (e.code == GoogleSignInExceptionCode.canceled) return cancelled;
    return 'Google sign-in failed (${e.code.name}).';
  } on FirebaseAuthException catch (e) {
    return _message(e.code);
  } catch (_) {
    return 'Something went wrong. Please try again.';
  }
}
}
