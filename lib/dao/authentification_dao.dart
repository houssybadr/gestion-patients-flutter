import 'package:firebase_auth/firebase_auth.dart';
import 'package:gestion_patients_flutter/controllers/enums/user_filtre.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/dao/patient_dao.dart';
import 'package:get/get.dart';

import 'doctor_dao.dart';

class AuthentificationDao {
  
  static Future login({required String email,required String password}) async { 
      PatientDao patientDao =PatientDao();
      DoctorDao doctorDao =DoctorDao();
      await FirebaseAuth.instance.signInWithEmailAndPassword(email:email ,password:password );

      bool isPatient=await patientDao.emailExists(email: email);
      bool isDoctor=await doctorDao.emailExists(email: email);

      if(isPatient){
        

        Get.find<SessionVariablesController>().userId=await patientDao.getPatientId(email: email);
        Get.find<SessionVariablesController>().userType=UserFiltre.patient;
        Get.find<SessionVariablesController>().userLastName=(await patientDao.getPatient( await patientDao.getPatientId(email: email))).lname;
        Get.find<SessionVariablesController>().userFirstName=(await patientDao.getPatient( await patientDao.getPatientId(email: email))).fname;

      }else if(isDoctor){
        Get.find<SessionVariablesController>().userId=await doctorDao.getDoctorId(email: email);
        Get.find<SessionVariablesController>().userType=UserFiltre.doctor;
        Get.find<SessionVariablesController>().userFirstName=(await doctorDao.getDoctor( Get.find<SessionVariablesController>().userId)).fname;
        Get.find<SessionVariablesController>().userLastName=(await doctorDao.getDoctor( Get.find<SessionVariablesController>().userId)).lname;
      }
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
    Get.find<SessionVariablesController>().clear();
    await FirebaseAuth.instance.signOut();
  }

  
}