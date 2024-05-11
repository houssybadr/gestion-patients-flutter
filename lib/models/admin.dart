import 'package:gestion_patients_flutter/models/person.dart';

class Admin extends Person{

  Admin(
    {
      required super.lname,
      required super.fname, 
      required super.email, 
      required super.password, 
      required super.phoneNumber, 
      required super.cin,
    }
  );

  factory Admin.fromJson(Map<String, dynamic> json)=>Admin(
    fname:  json['prenom'] as String,
    lname: json['nom'] as String,
    email: json['email'] as String,
    password: "#########",
    cin: json['cin'] as String,
    phoneNumber: json['numero_telephone'] as String,
  );

  Map<String,dynamic> toJson()=>{
    "nom":lname,
    "prenom":fname,
    "email":email,
    "cin":cin,
    "numero_telephone":phoneNumber
  };
}


