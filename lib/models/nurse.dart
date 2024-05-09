import 'package:gestion_patients_flutter/models/staff.dart';

import 'department.dart';
import 'qualification.dart';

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

  factory Nurse.fromJson(Map<String, dynamic> json) {
    return Nurse(
      fname: json['prenom'],
      lname: json['nom'],
      email: json['email'],
      password: "#######",
      phoneNumber: json['numero_telephone'],
      cin: json['cin'],
      department:Department(json['department']??"test"),
      qualification: Qualification(json['qualification']??"test"),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'prenom': fname,
      'nom': lname,
      'email': email,
      'numero_telephone': phoneNumber,
      'cin': cin,
      'department': department.dlabel,
      'qualification': qualification.qlable,
    };
  }

  Nurse copyWith({
    String? fname,
    String? lname,
    String? email,
    String? password,
    String? phoneNumber,
    String? cin,
    Department? department,
    Qualification? qualification,
  }) {
    return Nurse(
      fname: fname ?? this.fname,
      lname: lname ?? this.lname,
      email: email ?? this.email,
      password: password ?? this.password,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      cin: cin ?? this.cin,
      department: department ?? this.department,
      qualification: qualification ?? this.qualification,
    );
  }

}