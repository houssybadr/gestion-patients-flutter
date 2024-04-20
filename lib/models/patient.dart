import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/person.dart';

class Patient extends Person{

  final List<Appointment> _patientapps;

  Patient(
    super._fname,
    super._lname,
    super._email,
    super._password,
    super._notiffications,
    this._patientapps
  );

  List<Appointment> get patientappointment => _patientapps;
}


