// ignore_for_file: unnecessary_getters_setters

import 'package:gestion_patients_flutter/controllers/enums/user_filtre.dart';
import 'package:get/get.dart';

import '../models/nurse.dart';

class SessionVariablesController extends GetxController{

  late String _userId;
  late String _userFirstName;
  late String _userLastName;
  late UserFiltre _userType;
  late Nurse? _nurse;

  bool isPatient() => _userType == UserFiltre.patient;
  bool isDoctor() => _userType == UserFiltre.doctor;
  bool isNurse() => _userType == UserFiltre.nurse;
  bool isAdmin() => _userType == UserFiltre.admin;

  String get userFirstName => _userFirstName;
  String get userId => _userId;
  UserFiltre get userType => _userType;
  String get userLastName => _userLastName;
  Nurse get nurse => _nurse!;


  set userId(String value) => _userId = value;
  set userType(UserFiltre value) => _userType = value;
  set userFirstName(String value) => _userFirstName = value;
  set userLastName(String value) => _userLastName = value;
  set nurse(Nurse value) => _nurse = value;

  void clear(){
    _userId="";
    _userFirstName="";
    _userLastName="";
    _nurse=null;
    _userType=UserFiltre.none;
  }
  
}
