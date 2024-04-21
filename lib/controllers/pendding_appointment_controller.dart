
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/dao/appoitement_dao.dart';
import 'package:get/get.dart';
import '../models/appointment.dart';
import '../models/enums/filtre.dart';

class PenddingAppointmentController extends GetxController {
  late AppoitementDao _appoitementDao;

  PenddingAppointmentController(){
    _appoitementDao=AppoitementDao("7tFeAWTHU6EpxyDjiNPE");
  }

  Stream<QuerySnapshot> getUpcomingAppointements(){
    return _appoitementDao.getUpcomingAppointements();
  }

  Stream<QuerySnapshot> getNextPatientAppointement(){
    return _appoitementDao.getNextPatientAppointement();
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
