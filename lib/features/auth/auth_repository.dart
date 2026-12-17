import 'package:firebase_auth/firebase_auth.dart';

/// The account boundary. Implementations must perform real authentication.
abstract interface class AuthRepository {
  Future<String?> currentUserEmail();
  Future<void> signIn(String email, String password);
  Future<void> register(String email, String password);
  Future<void> sendVerificationEmail();
  Future<bool> isEmailVerified();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> signOut();
}

/// Used while a cloud account provider is not configured. Guest discovery works
/// without suggesting that account actions have succeeded.
class UnconfiguredAuthRepository implements AuthRepository {
  Never get _unavailable => throw StateError(
    'Cloud accounts are not configured on this build. Continue as a guest.',
  );

  @override
  Future<String?> currentUserEmail() async => null;
  @override
  Future<void> signIn(String email, String password) async => _unavailable;
  @override
  Future<void> register(String email, String password) async => _unavailable;
  @override
  Future<void> sendVerificationEmail() async => _unavailable;
  @override
  Future<bool> isEmailVerified() async => false;
  @override
  Future<void> sendPasswordResetEmail(String email) async => _unavailable;
  @override
  Future<void> signOut() async {}
}

class FirebaseAccountRepository implements AuthRepository {
  FirebaseAccountRepository(this.auth);
  final FirebaseAuth auth;

  @override
  Future<String?> currentUserEmail() async =>
      auth.currentUser?.emailVerified == true ? auth.currentUser?.email : null;
  @override
  Future<void> signIn(String email, String password) async {
    final result = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    if (result.user?.emailVerified != true) {
      await auth.signOut();
      throw StateError('Verify your email before signing in.');
    }
  }

  @override
  Future<void> register(String email, String password) async =>
      auth.createUserWithEmailAndPassword(email: email, password: password);
  @override
  Future<void> sendVerificationEmail() async {
    final user = auth.currentUser;
    if (user == null) {
      throw StateError('Sign in before requesting verification.');
    }
    if (!user.emailVerified) await user.sendEmailVerification();
  }

  @override
  Future<bool> isEmailVerified() async {
    final user = auth.currentUser;
    if (user == null) return false;
    await user.reload();
    return auth.currentUser?.emailVerified ?? false;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async =>
      auth.sendPasswordResetEmail(email: email);
  @override
  Future<void> signOut() => auth.signOut();
}
