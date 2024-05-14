import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/models/enums/filtre.dart';
import 'package:gestion_patients_flutter/models/report.dart';

import 'enums/state.dart';

class Appointment {
  
  late Timestamp date;
  late Filtre filtre;
  late appointmentState state;
  late String doctorId;
  late Report? report;

  Appointment(
    {
    required this.date,
    required this.filtre,
    required this.doctorId,
    required this.state,
    required this.report, 
    }
  );

  Appointment.fromJson(Map<String, dynamic> json) {
  date = json['date'] as Timestamp;
  doctorId = json['doctorId'] as String;
  report = null;
  switch (json['etat'] as String) {
    case "attended":
      state = appointmentState.attended;
      break;
    case "cancelled":
      state = appointmentState.cancelled;
      break;
    case "waiting":
      state = appointmentState.waiting;
      break;
    default:
  }
  switch (json['type'] as String) {
    case "consultation":
      filtre = Filtre.consultation;
      break;
    case "surgery":
      filtre = Filtre.surgery;
      break;
    case "follow up consultation":
      filtre = Filtre.followUpConsultaion;
      break;
    case "medical exam":
      filtre = Filtre.medicalExam;
      break;
    case "surgery follow up":
      filtre = Filtre.surgeryFollowUp;
      break;
    case "urgency":
      filtre = Filtre.urgency;
      break;
    
    default:
  }
  
}


   Map<String,dynamic> toJson(){
    String appoitmentState;
    String appoitmentFiltre;

    switch (state) {
      case appointmentState.attended:
        appoitmentState="attended";
        break;
      case appointmentState.cancelled:
        appoitmentState="cancelled";
        break;
      case appointmentState.waiting:
        appoitmentState="waiting";
        break;
    }

    switch (filtre) {
      case Filtre.consultation:
        appoitmentFiltre="consultation";
        break;
      case Filtre.surgery:
        appoitmentFiltre="surgery";
        break;
      case Filtre.followUpConsultaion:
        appoitmentFiltre="follow up consultation";
        break;
      case Filtre.medicalExam :
        appoitmentFiltre="medical exam";
        break;
      case Filtre.surgeryFollowUp:
        appoitmentFiltre="surgery follow up";
        break;
      case Filtre.urgency:
        appoitmentFiltre="urgency";
        break;
    }


    return{
      "date":date,
      "doctorId":doctorId,
      "etat":appoitmentState,
      "type":appoitmentFiltre,
    };
      
   }
  
   Appointment copyWith({
    Timestamp? date,
    Filtre? filtre,
    appointmentState? state,
    Report? report,
    String? doctorId
  }) {
    return Appointment(
      date: date ?? this.date,
      filtre: filtre ?? this.filtre,
      state: state ?? this.state,
      report: report ?? this.report, 
      doctorId: doctorId ?? this.doctorId,
    );
  }

}