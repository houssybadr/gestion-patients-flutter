import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/dao/collections_names.dart';
import 'package:get/get.dart';


import '../models/appointment.dart';

class AppoitementDao{

  late CollectionReference _appointements;
  late String _patientId;


  AppoitementDao(String patientId){
    _patientId=patientId;
    _appointements = FirebaseFirestore.instance
    .collection(CollectionNames.PATIENT_COLLECTION_NAME)
    .doc(_patientId)
    .collection(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .withConverter<Appointment>(
      fromFirestore: (snapshots, _) => Appointment.fromJson(snapshots.data()!),
      toFirestore: (appointment, _) => appointment.toJson(),
    );

    

  }

  Future<void> addappointment({required Appointment appointment}) async{
    await _appointements.add(appointment);
  }

  Stream<QuerySnapshot> getUpcomingAppointementsPatientVersion(){
    DateTime today = DateTime.now(); 
    DateTime startOfToday = DateTime(today.year, today.month, today.day); 
    return  _appointements
    .where('etat',isEqualTo: 'waiting')
    .orderBy("date",descending: false)
    .where('date', isGreaterThanOrEqualTo: startOfToday) 
    .snapshots();
  }

  Stream<QuerySnapshot> getCancelldAppointementsPatientVersion(){
    return  _appointements
    .where('etat',isEqualTo: 'cancelled')
    .orderBy("date",descending: false)
    .snapshots();
  }

  Future<int> countAppointmentsPatinetVersion() async{
    QuerySnapshot querySnapshot = await _appointements.get();
    return  querySnapshot.size;
  }

  Future<int> countAttendedAppointmentsDoctorVersion() async{
    QuerySnapshot querySnapshot = await _appointements.where('etat',isEqualTo: 'attended').get();
    return  querySnapshot.size;
  }

  Future<int> countCanceledAppointmentsDoctorVersion() async{
    QuerySnapshot querySnapshot = await _appointements.where('etat',isEqualTo: 'cancelled').get();
    return  querySnapshot.size;
  }



  Stream<QuerySnapshot> getAttendedAppointementsPatientVersion(){
    return  _appointements
    .where('etat',isEqualTo: 'attended')
    .orderBy("date",descending: false)
    .snapshots();
  }

Stream<QuerySnapshot> getAllAppointments() {
    DateTime today = DateTime.now(); // Obtient la date actuelle

    DateTime startOfToday = DateTime(today.year, today.month, today.day); 
   
    Query appointments = FirebaseFirestore.instance
    .collectionGroup(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .where('etat', isEqualTo: 'waiting')
    .where('date', isGreaterThanOrEqualTo: startOfToday) 
    .orderBy("date", descending: false);
    return appointments.snapshots();
  }


  Stream<QuerySnapshot> getTodaysAppointmentsDoctorVersion() {
    DateTime today = DateTime.now(); 

    DateTime startOfToday = DateTime(today.year, today.month, today.day); 
    DateTime endOfToday = DateTime(today.year, today.month, today.day, 23, 59, 59); 
    Query appointments = FirebaseFirestore.instance
    .collectionGroup(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .where('etat', isEqualTo: 'waiting')
    .where('doctorId', isEqualTo: Get.find<SessionVariablesController>().userId)
    .where('date', isGreaterThanOrEqualTo: startOfToday) 
    .where('date', isLessThanOrEqualTo: endOfToday) 
    .orderBy("date", descending: false);
    return appointments.snapshots();
  }

  Stream<QuerySnapshot> getNextAppointmentsDoctorVersion() {
    DateTime today = DateTime.now(); 

    DateTime startOfToday = DateTime(today.year, today.month, today.day); 
    DateTime endOfToday = DateTime(today.year, today.month, today.day, 23, 59, 59); 
    Query appointments = FirebaseFirestore.instance
    .collectionGroup(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .where('etat', isEqualTo: 'waiting')
    .where('doctorId', isEqualTo: Get.find<SessionVariablesController>().userId)
    .where('date', isGreaterThanOrEqualTo: startOfToday) 
    .where('date', isLessThanOrEqualTo: endOfToday) 
    .orderBy("date", descending: false)
    .limit(1);
    return appointments.snapshots();
  }

  Future<QuerySnapshot> getNextAppointmentsNurseVersion() {
    DateTime today = DateTime.now(); 

    DateTime startOfToday = DateTime(today.year, today.month, today.day); 
    return FirebaseFirestore.instance
      .collection(CollectionNames.DOCTOR_COLLECTION_NAME)
      .where('department', isEqualTo: Get.find<SessionVariablesController>().nurse.department.dlabel)
      .get()
      .then((querySnapshot) {
        List<String> doctorIds = [];
        querySnapshot.docs.forEach((doc) {
          doctorIds.add(doc.id);
        });
        return FirebaseFirestore.instance
            .collectionGroup(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
            .where('doctorId', whereIn: doctorIds)
            .where('etat', isEqualTo: 'waiting')
            .where('date', isGreaterThanOrEqualTo: startOfToday)
            .orderBy('date', descending: false)
            .limit(1)
            .get();
      });
  }

  Future<QuerySnapshot> getUpcommingAppointmentsNurseVersion() {
    DateTime today = DateTime.now(); 

    DateTime startOfToday = DateTime(today.year, today.month, today.day); 
    return FirebaseFirestore.instance
      .collection(CollectionNames.DOCTOR_COLLECTION_NAME)
      .where('department', isEqualTo: Get.find<SessionVariablesController>().nurse.department.dlabel)
      .get()
      .then((querySnapshot) {
        List<String> doctorIds = [];
        querySnapshot.docs.forEach((doc) {
          doctorIds.add(doc.id);
        });
        return FirebaseFirestore.instance
            .collectionGroup(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
            .where('doctorId', whereIn: doctorIds)
            .where('etat', isEqualTo: 'waiting')
            .where('date', isGreaterThanOrEqualTo: startOfToday)
            .orderBy('date', descending: false)
            .get();
      });
  }


  Stream<QuerySnapshot> getNextPatientAppointementPatientVersion(){

    DateTime today = DateTime.now(); 
    DateTime startOfToday = DateTime(today.year, today.month, today.day); 

    return  _appointements
    .where('etat',isEqualTo: 'waiting')
    .where('date', isGreaterThanOrEqualTo: startOfToday) 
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

  Future<void> setStat({required String etat,required String documentId}) async{
    await  FirebaseFirestore.instance
    .collection(CollectionNames.PATIENT_COLLECTION_NAME)
    .doc(_patientId)
    .collection(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .doc(documentId)
    .set({'etat':etat},SetOptions(merge: true),);
  }

  Future<void> setdate({required DateTime date, required String documentId}) async{
    await  FirebaseFirestore.instance
    .collection(CollectionNames.PATIENT_COLLECTION_NAME)
    .doc(_patientId)
    .collection(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .doc(documentId)
    .set({'date':date},SetOptions(merge: true),);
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