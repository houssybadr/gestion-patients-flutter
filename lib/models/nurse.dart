import 'package:gestion_patients_flutter/models/staff.dart';

class Nurse extends Staff {
  
  Nurse(
    {
      required super.fname, 
      required super.lname, 
      required super.email, 
      required super.password, 
      required super.phoneNumber, 
      required super.cin, 
      required super.department, 
      required super.qualification
    }
    
  );

}