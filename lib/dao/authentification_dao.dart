import 'package:firebase_auth/firebase_auth.dart';
import 'package:gestion_patients_flutter/dao/patient_dao.dart';

class AuthentificationDao {

  static Future login({required String email,required String password}) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(email:email ,password:password );
  }

  static Future resetPassword({required String email})async {
    PatientDao patientDao =PatientDao();
    bool exists=await patientDao.emailExists(email: email);
    if(!exists){
      throw Exception('user-not-found');
    }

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