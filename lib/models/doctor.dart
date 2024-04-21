import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/staff.dart';

class Doctor extends Staff {
  
  final List<Appointment> _doctorapps;

  Doctor(
    super._fname,
    super._lname,
    super._email,
    super._password,
    super._phoneNumber, 
    super._cin,
    //super._notiffications,
    super._department,
    super._qualification,
   
    
    this._doctorapps
  );

  List<Appointment> get doctorappointment => _doctorapps;

}