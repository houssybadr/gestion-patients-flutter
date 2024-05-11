import 'package:get/get.dart';

class AddStaffController extends GetxController{

  List<String> departmets = [
    "ophtalmologie",
    "cardiologie",
  ];
  String? selecteddepartment;  
  void changetheselected(String? value){
    selecteddepartment = value;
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
}