import 'package:gestion_patients_flutter/models/department.dart';
import 'package:gestion_patients_flutter/models/person.dart';
import 'package:gestion_patients_flutter/models/qualification.dart';

class Staff extends Person{

  final Department _department;
  final Qualification _qualification;
  
  Staff(
    super._fname,
    super._lname,
    super._email,
    super._password,
    super._phoneNumber,
    super._cin,
    //super._notiffications,           
    this._department,
    this._qualification
  );

  Department get department => _department;
  Qualification get qualification => _qualification;

}