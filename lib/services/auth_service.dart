import 'package:firebase_auth/firebase_auth.dart';
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Stream<User?> get authStateChanges => _auth.authStateChanges();
  Future<void> signIn(String e, String p) => _auth.signInWithEmailAndPassword(email: e, password: p);
  Future<void> signUp(String e, String p) => _auth.createUserWithEmailAndPassword(email: e, password: p);
  Future<void> signOut() => _auth.signOut();
}