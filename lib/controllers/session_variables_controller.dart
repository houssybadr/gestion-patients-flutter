import 'package:gestion_patients_flutter/controllers/enums/user_filtre.dart';
import 'package:get/get.dart';

class SessionVariablesController extends GetxController{

  late String _userId;
  late String _userFirstName;
  late String _userLastName;
  late UserFiltre _userType;

  bool isPatient() => _userType == UserFiltre.patient;
  bool isDoctor() => _userType == UserFiltre.doctor;

  String get userFirstName => _userFirstName;
  String get userId => _userId;
  UserFiltre get userType => _userType;
  String get userLastName => _userLastName;

  set userId(String value) => _userId = value;
  set userType(UserFiltre value) => _userType = value;
  set userFirstName(String value) => _userFirstName = value;
  set userLastName(String value) => _userLastName = value;

  void clear(){
    _userId="";
    _userFirstName="";
    _userLastName="";
    _userType=UserFiltre.none;
  }
  
}
