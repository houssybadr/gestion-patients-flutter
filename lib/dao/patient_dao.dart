import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/dao/collections_names.dart';

import '../models/patient.dart';

class PatientDao {
  late CollectionReference _patients;
  PatientDao(){
    _patients = FirebaseFirestore.instance
    .collection(CollectionNames.PATIENT_COLLECTION_NAME)
    .withConverter<Patient>(
      fromFirestore: (snapshot, _) => Patient.fromJson(snapshot.data()!),
      toFirestore: (patient,_)=>patient.toJson()
    );
  }
    

  Future<void> addPatient({required Patient patient}) async{
    await _patients.add(patient);
  }

  Future<bool> emailExists({required String email}) async{
    QuerySnapshot patientSnapshot=await _patients.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    if(patientSnapshot.docs.isNotEmpty){
       return true;
    }
    return false;
  }

  Future<String> getPatientId({required String email}) async{
    QuerySnapshot patientSnapshot=await _patients.where('email',isEqualTo: email).get();
    return patientSnapshot.docs.first.id;
  }

  
  Stream<DocumentSnapshot> getDoctorSnapshot(String documentId){
    return _patients.doc(documentId).snapshots();
  }


  Future<Patient> getPatient(String documentId) async {
    final snapshot = await _patients.doc(documentId).get();
    return snapshot.data()! as Patient;
  }

  Stream<DocumentSnapshot?> findPatientByAppointment(String appointmentID) {
  return FirebaseFirestore.instance
      .collectionGroup('appointments')
      .where('appointmentID', isEqualTo: appointmentID)
      .snapshots()
      .asyncMap((querySnapshot) async {
    if (querySnapshot.docs.isNotEmpty) {
      String patientDocPath = querySnapshot.docs.first.reference.parent.parent!.path;
      return await FirebaseFirestore.instance.doc(patientDocPath).snapshots().first;
    }
    return null;
  });
}

}