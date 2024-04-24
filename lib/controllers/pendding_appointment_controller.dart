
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
  
  Future<void> setStat({required String etat,required String documentId}) async{
    await _appoitementDao.setStat(etat: etat, documentId: documentId);
  }
  
  void updateAppoitment({required String documentId,required Appointment appointement}){
    _appoitementDao.updateAppointment(
      documentId: documentId, 
      appointement: appointement
    );
  }

  /*Future<void> loadAppointments() async {
    try {
      List<Appointment> fetchedAppointments = await AppoitementDao("7tFeAWTHU6EpxyDjiNPE").getAppointements();
     
      appointments = fetchedAppointments; 
      update();
    } catch (e) {
      print('\n\n${e.toString()}\n\n');
    }
    
  }*/
  String filtreToImage(Filtre filtre){
    switch (filtre) {
      case Filtre.surgery:
        return "images/surgery.png";
      case Filtre.consultation:
        return "images/consultation.jpeg".tr;
    }
  }

  String filtreToString(Filtre filtre){
    switch (filtre) {
      case Filtre.consultation:
        return "66".tr;
      case Filtre.surgery:
        return "67".tr;
    }
  }
  

}
