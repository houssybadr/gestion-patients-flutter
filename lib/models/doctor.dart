import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/department.dart';
import 'package:gestion_patients_flutter/models/qualification.dart';
import 'package:gestion_patients_flutter/models/staff.dart';

class Doctor extends Staff {
  
  late List<Appointment>? doctorapps;

  Doctor(
    {
      required super.fname, 
      required super.lname, 
      required super.email, 
      required super.password, 
      required super.phoneNumber, 
      required super.cin, 
      required super.department, 
      required super.qualification,
      this.doctorapps
    }
  );

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      fname: json['prenom'],
      lname: json['nom'],
      email: json['email'],
      password: "#######",
      phoneNumber: json['numero_telephone'],
      cin: json['cin'],
      department:Department(json['department']??"test"),
      qualification: Qualification(json['qualification']??"test"),
      doctorapps: []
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

  Doctor copyWith({
    String? fname,
    String? lname,
    String? email,
    String? password,
    String? phoneNumber,
    String? cin,
    Department? department,
    Qualification? qualification,
  }) {
    return Doctor(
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