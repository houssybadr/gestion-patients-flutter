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
}