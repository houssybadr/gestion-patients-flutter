
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/dao/appoitement_dao.dart';
import 'package:get/get.dart';
import '../dao/doctor_dao.dart';
import '../dao/patient_dao.dart';
import '../models/appointment.dart';
import '../models/enums/filtre.dart';

class PenddingAppointmentController extends GetxController {

  late AppoitementDao _appoitementDao;
  late DoctorDao _doctorDao;
  late PatientDao _patientDao;

  PenddingAppointmentController(){
    _appoitementDao=AppoitementDao(Get.find<SessionVariablesController>().userId);
    _doctorDao=DoctorDao();
    _patientDao=PatientDao();
  }

  Stream<QuerySnapshot> getUpcomingAppointements(){
    return _appoitementDao.getUpcomingAppointementsPatientVersion();
  }
////////////////////////////////////////////////////////////////////////////////
  Stream<QuerySnapshot> getCancelldAppointementsPatientVersion(){
    return _appoitementDao.getCancelldAppointementsPatientVersion();
  }

  Stream<QuerySnapshot> getAttendedAppointementsPatientVersion(){
    return _appoitementDao.getAttendedAppointementsPatientVersion();
  }

  Future<double> getAttenddedAppointmentsStatistics() async {
  int count1 = await _appoitementDao.countAppointmentsPatinetVersion();
  int count2 = await _appoitementDao.countAttendedAppointmentsDoctorVersion();
  return double.parse((count2 /count1).toStringAsFixed(1)) ;
}

Future<double> getCancelledAppointmentsStatistics() async {
  int count1 = await _appoitementDao.countAppointmentsPatinetVersion();
  int count2 = await _appoitementDao.countCanceledAppointmentsDoctorVersion();
  return double.parse((count2 /count1).toStringAsFixed(1)) ; 
}

Future<QuerySnapshot> getNextAppointmentsNurseVersion(){
  return _appoitementDao.getNextAppointmentsNurseVersion();
}

Future<QuerySnapshot> getUpcommingAppointmentsNurseVersion(){
  return _appoitementDao.getUpcommingAppointmentsNurseVersion();
}


  ////////////////////////////////////////////////////////////////////////////////

  Stream<QuerySnapshot>? getTodaysAppointementsDoctorVersion(){
    try{
      return _appoitementDao.getTodaysAppointmentsDoctorVersion();
    }catch(e){
      print(e.toString());
      return null;
    }
    
  }

  Stream<QuerySnapshot> getNextPatientAppointement(){
    return _appoitementDao.getNextPatientAppointementPatientVersion();
  }

  Stream<QuerySnapshot> getNextAppointmentsDoctorVersion(){
    return _appoitementDao.getNextAppointmentsDoctorVersion();
  }

  Stream<DocumentSnapshot> getDoctorSnapshot(String documentId){
    return _doctorDao.getDoctorSnapshot(documentId);
  }

  Stream<DocumentSnapshot?>? findPatientByAppoitment(String appointmentID){
    try{
      return _patientDao.findPatientByAppointment(appointmentID);
    }catch(e){
      printError(info:e.toString());
      return null;
    }
    
  }

  Future<String> findPatientIDByAppoitment(String appointmentID) async{
    try{
      final patientSnapshot = await _patientDao.findPatientByAppointment(appointmentID).first;
      return patientSnapshot!.id;
    }catch(e){
      printError(info:e.toString());
      return '';
    }
    
  }

  void updateAppoitmentnurse({required String patientId, required String documentId,required Appointment appointement}){
    AppoitementDao appoitementDao = AppoitementDao(patientId);
    appoitementDao.updateAppointment(
      documentId: documentId, 
      appointement: appointement
    );
  }
  
  Future<void> setStat({required String etat,required String documentId}) async{
    await _appoitementDao.setStat(etat: etat, documentId: documentId);
  }
  
  void updateAppoitment({required String documentId,required Appointment appointement}){
    _appoitementDao.updateAppointment(
      documentId: documentId, 
      appointement: appointement
    );
  }


  String filtreToImage(Filtre filtre){
    switch (filtre) {
      case Filtre.surgery:
        return "images/surgery.png";
      case Filtre.consultation:
        return "images/consultation.jpeg";
      case Filtre.followUpConsultaion:
        return "images/followupconsultaion.jpg";
      case Filtre.medicalExam :
        return "images/medicalexam.jpg";
      case Filtre.surgeryFollowUp:
        return "images/followupsurgery.jpeg";
      case Filtre.urgency:
        return "images/urgency.png";
    }
  }

  String filtreToString(Filtre filtre){
    switch (filtre) {
      case Filtre.consultation:
        return "66".tr;
      case Filtre.surgery:
        return "67".tr;
      case Filtre.followUpConsultaion:
        return "71".tr;
      case Filtre.medicalExam :
        return "73".tr;
      case Filtre.surgeryFollowUp:
        return "74".tr;
      case Filtre.urgency:
        return "72".tr;
    }
  }
  

}
