import 'package:firebase_auth/firebase_auth.dart';

class AuthentificationDao {

  static Future login({required String email,required String password}) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(email:email ,password:password );
  }

  static Future resetPassword({required String email})async {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

  static Future signUp({
                required String firstName,
                required String lastName,
                required String id,
                required String email,
                required String password,
                required String phoneNumber,
              })async {
    await _createAccount(email: email, password: password);
  }

  static Future<void> _createAccount({required String email,required String password})async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
  }

  static Future<void> signOut()async {
    await FirebaseAuth.instance.signOut();
  }

  
}