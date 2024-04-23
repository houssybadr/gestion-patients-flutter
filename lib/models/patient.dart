import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/person.dart';

class Patient extends Person{

  late List<Appointment>? patientApps;

  Patient(
    {
      required super.lname,
      required super.fname, 
      required super.email, 
      required super.password, 
      required super.phoneNumber, 
      required super.cin,
      this.patientApps, 
    }
    //super._notiffications,
  );

  Patient.fromJson(Map<String, dynamic> json)
    : patientApps = [],
    super(
      fname:  json['prenom'] as String,
      lname: json['nom'] as String,
      email: json['email'] as String,
      password: "#########",
      cin: json['cin'] as String,
      phoneNumber: json['numero_telephone'] as String,
    // json['notifications'] as List<Notiffication>,
  );

  Map<String,dynamic> toJson()=>{
    "nom":lname,
    "prenom":fname,
    "email":email,
    "cin":cin,
    "numero_telephone":phoneNumber
  };
}


