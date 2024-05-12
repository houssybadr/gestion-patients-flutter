import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/dao/doctor_dao.dart';
import 'package:gestion_patients_flutter/dao/nurse_dao.dart';
import 'package:gestion_patients_flutter/dao/patient_dao.dart';
import 'package:gestion_patients_flutter/screens/alert_dialog.dart';
import 'package:get/get.dart';

class DeleteController extends GetxController {
  
  late DoctorDao _doctorDao;
  late PatientDao _patientDao;
  late NurseDao _nurseDao;

  DeleteController(){
    _doctorDao = DoctorDao();
    _patientDao = PatientDao();
    _nurseDao = NurseDao();
  }

  Stream<QuerySnapshot> getAllPatients(){
    return _patientDao.getAllPatientsStream();
  }

  Stream<QuerySnapshot> getAllDoctors(){
    return _doctorDao.getAllDoctorsStream();
  }

  Stream<QuerySnapshot> getAllNurses(){
    return _nurseDao.getAllNursessStream();
  }
    
  Stream<QuerySnapshot> getStream() {
    final thedeletedkind = Get.parameters['kind'];
    if (thedeletedkind == "nurses") {
      return getAllNurses();
    } else if (thedeletedkind == "doctors") {
      return getAllDoctors();
    } else if (thedeletedkind == "patients") {
      return getAllPatients();
    } else {
      throw Exception("Invalid kind: $thedeletedkind");
    }
  }

  void deleteItem(String itemId, BuildContext context) async{
    final thedeletedkind = Get.parameters['kind'];
    if (thedeletedkind == "nurses") {
      showDialog(
          context: context,
          builder: (context) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.secondary,
              ),
            );
          },
          barrierDismissible: false);
      await _nurseDao.deleteNurse(itemId);
      CustomAlertDialog.show(
        context: context,
        message: "the nurse is deleted", //translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Navigator.pop(context);
          Get.back();
        });
    } else if (thedeletedkind == "doctors") {
      showDialog(
          context: context,
          builder: (context) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.secondary,
              ),
            );
          },
          barrierDismissible: false);
      await _doctorDao.deleteDoctor(itemId);
      CustomAlertDialog.show(
        context: context,
        message: "the doctor is deleted", //translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Navigator.pop(context);
          Get.back();
        });
    } else if (thedeletedkind == "patients") {
      showDialog(
          context: context,
          builder: (context) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.secondary,
              ),
            );
          },
          barrierDismissible: false);
      await _patientDao.deletePatient(itemId);
      CustomAlertDialog.show(
        context: context,
        message: "the patient is deleted", //translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Navigator.pop(context);
          Get.back();
        });
    }
    // You can call the respective delete methods here using the itemId
  }
}