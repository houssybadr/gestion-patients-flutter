import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/dao/collections_names.dart';

import '../models/doctor.dart';

class DoctorDao{
  late CollectionReference _doctors;
  DoctorDao(){
    _doctors=FirebaseFirestore.instance
    .collection(CollectionNames.DOCTOR_COLLECTION_NAME)
    .withConverter<Doctor>(
      fromFirestore: (snapshot,_)=>Doctor.fromJson(snapshot.data() as Map<String,dynamic>), 
      toFirestore: (doctor,_)=>doctor.toJson()
    );
  }

  Future<void> adddoctor({required Doctor doctor}) async{
    await _doctors.add(doctor);
  }

  Stream<DocumentSnapshot> getDoctorSnapshot(String documentId){
    return _doctors.doc(documentId).snapshots();
  }

  Future<Doctor> getDoctor(String documentId) async{
    final snapshot = await _doctors.doc(documentId).get();
    return snapshot.data() as Doctor;
  }

  Future<bool> emailExists({required String email}) async{
    QuerySnapshot doctorSnapshot=await _doctors.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    if(doctorSnapshot.docs.isNotEmpty){
       return true;
    }
    return false;
  }

  Future<String> getDoctorId({required String email}) async{
    QuerySnapshot doctorSnapshot=await _doctors.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    return doctorSnapshot.docs.first.id;
  }

  Future<String> getRandomDoctorByDep(String? department) async {
    try {
      final querySnapshot = await _doctors
          .where('department', isEqualTo: department)
          .get();

      final doctors = querySnapshot.docs;

      if (doctors.isNotEmpty) {
        final random = Random();
        final randomIndex = random.nextInt(doctors.length);
        return doctors[randomIndex].id;
      } else {
        return '';
      }
    } catch (e) {
      return ''; // Return null in case of error
    }
  }

  Stream<QuerySnapshot> getAllDoctorsStream() {
  
    CollectionReference doctorsCollection =
        FirebaseFirestore.instance.collection(CollectionNames.DOCTOR_COLLECTION_NAME);

    return doctorsCollection.snapshots();
  }

  Future<void> deleteDoctor(String doctorId) async {
    try {
      // Retrieve the patient document
      DocumentSnapshot doctorSnapshot = await FirebaseFirestore.instance
          .collection(CollectionNames.DOCTOR_COLLECTION_NAME)
          .doc(doctorId)
          .get();

      // Check if patient document exists
      if (doctorSnapshot.exists) {

        // Get the appointments subcollection from the patient document
        QuerySnapshot appointmentsSnapshot = await  FirebaseFirestore.instance
            .collectionGroup(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
            .where('doctorId', isEqualTo: doctorId)
            .orderBy("date", descending: false)
            .get();

        // Loop through each appointment document
        for (QueryDocumentSnapshot appointmentDoc in appointmentsSnapshot.docs) {
          // Check if the appointment document exists
          if (appointmentDoc.exists) {
            // Get the reference to the report collection within the appointment
            CollectionReference reportCollectionRef =
                appointmentDoc.reference.collection(CollectionNames.REPORT_COLLECTION_NAME);
            // Query the report collection for the appointment
            QuerySnapshot reportSnapshot = await reportCollectionRef.get();

            // Check if any report document exists for the appointment
            if (reportSnapshot.docs.isNotEmpty) {
              // Loop through each report document and print its data
              for (QueryDocumentSnapshot reportDoc in reportSnapshot.docs) {
                await reportDoc.reference.delete();
              }
            }
            await appointmentDoc.reference.delete();
          }
        }
        await doctorSnapshot.reference.delete();
      }
    } catch (e) {
      // Handle any errors
      print('Error getting reports for appointments: $e');
    }
  }
}