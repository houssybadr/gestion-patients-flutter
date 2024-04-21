import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/notiffication.dart';
import 'package:gestion_patients_flutter/models/person.dart';

class Patient extends Person{

  final List<Appointment> _patientApps;

  Patient(
    super._fname,
    super._lname,
    super._email,
    super._password,
    super._cin,
    super._phoneNumber,
    //super._notiffications,
    this._patientApps
  );

Patient.fromJson(Map<String, dynamic> json)
      : _patientApps = [],
        super(
          json['prenom'] as String,
          json['nom'] as String,
          json['email'] as String,
          "#########",
          json['cin'] as String,
          json['numero_telephone'] as String,
         // json['notifications'] as List<Notiffication>,
        );

  List<Appointment> get patientappointment => _patientApps;
}


