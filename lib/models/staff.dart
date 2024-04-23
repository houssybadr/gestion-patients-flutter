import 'package:gestion_patients_flutter/models/department.dart';
import 'package:gestion_patients_flutter/models/person.dart';
import 'package:gestion_patients_flutter/models/qualification.dart';

class Staff extends Person{

  late Department department;
  late Qualification qualification;
  
  Staff(
    {
      required super.fname, 
      required super.lname, 
      required super.email, 
      required super.password, 
      required super.phoneNumber, 
      required super.cin,
      required this.department,
      required this.qualification
    }             
  );


}