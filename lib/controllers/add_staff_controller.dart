import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/dao/doctor_dao.dart';
import 'package:gestion_patients_flutter/dao/nurse_dao.dart';
import 'package:gestion_patients_flutter/models/department.dart';
import 'package:gestion_patients_flutter/models/doctor.dart';
import 'package:gestion_patients_flutter/models/nurse.dart';
import 'package:gestion_patients_flutter/models/qualification.dart';
import 'package:gestion_patients_flutter/screens/alert_dialog.dart';
import 'package:get/get.dart';

class AddStaffController extends GetxController{

  List<String> departmets = [
    "81".tr,
    "82".tr,
    "83".tr,
    "84".tr,
  ];
  String? selecteddepartment;  
  void changetheselected(String? value){
    //final String value2=value!.toLowerCase().trim();
    if(/* value2=="ophtalmology" || value2=="ophtalmologie" || value2=="طب العيون" */ value == "81".tr){
      selecteddepartment="ophtalmologie";
    }else if(/* value2=="gynécologie" || value2=="gynecology" || value2=="طب النساء والتوليد" */value == "83".tr){
      selecteddepartment="gynécologie";
    }else if(/* value2=="cardiology" || value2=="cardiologie" || value2=="طب القلب" */value == "82".tr){
      selecteddepartment="cardiologie";
    }else if(/* value2=="neurologie" || value2=="neurology" || value2=="طب الأعصاب" */value == "84".tr){
      selecteddepartment="neurologie";
    }
    printError(info: selecteddepartment!);
    update();
  }

  ///////////////////////////////////////////////
  var isDoctorSelected = false;
  var isNurseSelected = true;

  // Method to update doctor selection
  void selectDoctor() {
    isDoctorSelected = true;
    isNurseSelected = false;
    update(); // Update the UI
  }

  // Method to update nurse selection
  void selectNurse() {
    isDoctorSelected = false;
    isNurseSelected = true;
    update(); // Update the UI
  }


  Future<void> addemployee({
    required BuildContext context,
    required String firstName,
    required String lastName,
    required String id,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {

    try {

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

      if(selecteddepartment == null){
        throw Exception("department-empty");
      }

      if(isDoctorSelected){
        DoctorDao doctordao = DoctorDao();

        await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);

        Doctor doctor = Doctor(
          fname: firstName, 
          lname: lastName, 
          email: email, 
          password: password, 
          phoneNumber: phoneNumber, 
          cin: id, 
          department: Department(selecteddepartment??"test"), 
          qualification: Qualification("sup")
        );

        await doctordao.adddoctor(doctor: doctor);
      }

      if(isNurseSelected){
        NurseDao nursedao = NurseDao();

        await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);

        Nurse nurse = Nurse(
          fname: firstName, 
          lname: lastName, 
          email: email, 
          password: password, 
          phoneNumber: phoneNumber, 
          cin: id, 
          department: Department(selecteddepartment??"test"), 
          qualification: Qualification("sup")
        );

        await nursedao.addnurse(nurse : nurse);
      }
      
      CustomAlertDialog.show(
            context: context,
            message: "the new staff is added", //translation
            type: AlertType.comfirmation,
            onTap: () {
              Navigator.pop(context);
              Get.back();
            });

    } on FirebaseAuthException catch (e) {
      Navigator.pop(context);
      if (e.code == "email-already-in-use") {
        CustomAlertDialog.show(
            context: context,
            message: "62".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      } else if (e.code == "invalid-email") {
        CustomAlertDialog.show(
            context: context,
            message: "61".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      } else {
        CustomAlertDialog.show(
            context: context,
            message: "58".tr,
            type: AlertType.comfirmation,
            onTap: () {
            Navigator.pop(context);
          });
      }
    } on Exception catch (e){
      if (e.toString() == "Exception: department-empty") {
        CustomAlertDialog.show(
            context: context,
            message: "department empty", //translation
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      }else if (e.toString() == "Exception: invalid-email") {
        Navigator.pop(context);
        CustomAlertDialog.show(
            context: context,
            message: "58".tr,
            type: AlertType.warning,
            onTap: () {
              Navigator.pop(context);
            });
      }
    }
  }
}