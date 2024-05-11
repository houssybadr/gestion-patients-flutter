import 'package:firebase_auth/firebase_auth.dart';
import 'package:gestion_patients_flutter/controllers/enums/user_filtre.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/dao/admin_dao.dart';
import 'package:gestion_patients_flutter/dao/patient_dao.dart';
import 'package:gestion_patients_flutter/models/patient.dart';
import 'package:get/get.dart';

import '../models/nurse.dart';
import 'doctor_dao.dart';
import 'nurse_dao.dart';

class AuthentificationDao {
  
  static Future login({required String email,required String password}) async { 
      PatientDao patientDao =PatientDao();
      DoctorDao doctorDao =DoctorDao();
      NurseDao nurseDao =NurseDao();
      AdminDao adminDao=AdminDao();

      await FirebaseAuth.instance.signInWithEmailAndPassword(email:email ,password:password );

      bool isPatient=await patientDao.emailExists(email: email);
      bool isDoctor=await doctorDao.emailExists(email: email);
      bool isNurse=await nurseDao.emailExists(email: email);
      bool isAdmin=await adminDao.emailExists(email: email);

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
      }else if(isNurse){
        Get.find<SessionVariablesController>().userId=await nurseDao.getNurseId(email: email);
        Get.find<SessionVariablesController>().userType=UserFiltre.nurse;
        Nurse nurse=await nurseDao.getNurse( Get.find<SessionVariablesController>().userId);
        Get.find<SessionVariablesController>().userFirstName=nurse.fname;
        Get.find<SessionVariablesController>().userLastName=nurse.lname;
        Get.find<SessionVariablesController>().nurse=nurse;
       
      }
      else if(isAdmin){
        Get.find<SessionVariablesController>().userId=await adminDao.getAdminId(email: email);
        print('userId: ${Get.find<SessionVariablesController>().userId}');
        Get.find<SessionVariablesController>().userType=UserFiltre.admin;
        Get.find<SessionVariablesController>().userFirstName=(await adminDao.getAdmin( Get.find<SessionVariablesController>().userId)).fname;
        Get.find<SessionVariablesController>().userLastName=(await adminDao.getAdmin( Get.find<SessionVariablesController>().userId)).lname;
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

  static Future signUp(Patient patient)async {
    await _createAccount(email: patient.email, password: patient.password);
  }

  static Future<void> _createAccount({required String email,required String password})async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);
  }

  static Future<void> signOut()async {
    Get.find<SessionVariablesController>().clear();
    await FirebaseAuth.instance.signOut();
  }

  
}