import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/dao/collections_names.dart';
import 'package:get/get.dart';


import '../models/appointment.dart';

class AppoitementDao{

  late CollectionReference _appointements;

  AppoitementDao(String patientId){
    _appointements = FirebaseFirestore.instance
    .collection(CollectionNames.PATIENT_COLLECTION_NAME)
    .doc(patientId)
    .collection(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .withConverter<Appointment>(
      fromFirestore: (snapshots, _) => Appointment.fromJson(snapshots.data()!),
      toFirestore: (appointment, _) => appointment.toJson(),
    );

  }

  Stream<QuerySnapshot> getUpcomingAppointementsPatientVersion(){
    return  _appointements
    .where('etat',isEqualTo: 'waiting')
    .orderBy("date",descending: false)
    .snapshots();
  }

  Stream<QuerySnapshot> getTodaysAppointementsDoctorVersion(){
    //print("UserId: ${Get.find<SessionVariablesController>().userId}");
    return  _appointements
    .where('etat',isEqualTo: 'waiting')
    .orderBy("date",descending: false)
    .snapshots();
  }

  Stream<QuerySnapshot> getNextPatientAppointementPatientVersion(){
    return  _appointements
    .where('etat',isEqualTo: 'waiting')
    .orderBy("date",descending: false)
    .limit(1)
    .snapshots();
  }

  Stream<QuerySnapshot> getNextPatientAppointementDoctorVersion(){
    return  _appointements.where('etat',isEqualTo: 'waiting')
    .where("doctorId",isEqualTo: Get.find<SessionVariablesController>().userId)
    .orderBy("date",descending: false)
    .limit(1)
    .snapshots();
  }

  void updateAppointment({required String documentId,required Appointment appointement}) {
    _appointements.doc(documentId).update(appointement.toJson());
  }


  /*Future<List<Appointment>> getAppointements() async{
    QuerySnapshot querySnapshot=await _appointements.orderBy("date", descending: true).get(const GetOptions(source: Source.server));
    List<Appointment> appointmentsArray=[];
    for (var doc in querySnapshot.docs) {
        Appointment appointment = doc.data() as Appointment;
        
        
        ReportDao reportDao=ReportDao(patientId: "7tFeAWTHU6EpxyDjiNPE", appointementId: doc.id);
        appointment.report=await reportDao.getReport();
        appointmentsArray.add(appointment); 
        printError(info: "\n===>appointement:${appointment.toString()}\n");
      }
    
    return appointmentsArray;
  }*/

 
}