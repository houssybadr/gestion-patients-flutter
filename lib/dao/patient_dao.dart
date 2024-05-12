import 'package:cloud_firestore/cloud_firestore.dart';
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

  
  Stream<DocumentSnapshot> getPatientSnapshot(String documentId){
    return _patients.doc(documentId).snapshots();
  }


  Future<Patient> getPatient(String documentId) async {
    final snapshot = await _patients.doc(documentId).get();
    return snapshot.data()! as Patient;
  }

  
  Stream<DocumentSnapshot?> findPatientByAppointment(String appointmentID) {
  return FirebaseFirestore.instance
      .collection(CollectionNames.PATIENT_COLLECTION_NAME) // Accéder à la collection 'Patients'
      .snapshots() // Écouter les changements dans la collection
      .asyncMap((querySnapshot) async {
        for (var patientDoc in querySnapshot.docs) {
          // Itérer sur chaque document Patient
          var rendezVousQuerySnapshot = await patientDoc.reference
              .collection(CollectionNames.APPOINTEMENT_COLLECTION_NAME) // Accéder à la sous-collection 'rendezVous' du patient
              .where(FieldPath.documentId, isEqualTo: appointmentID) // Filtrer les rendezVous avec l'ID spécifié
              .limit(1) // Limiter à un seul résultat, puisque l'ID devrait être unique
              .get(); // Obtenir le résultat de la requête

          if (rendezVousQuerySnapshot.docs.isNotEmpty) {
            // Si un rendezVous avec cet ID est trouvé dans la sous-collection du patient
            return patientDoc;
          }
        }

        // Si aucun rendezVous n'est trouvé avec l'ID spécifié, retourner un document vide
        return null;
      });
}

Stream<QuerySnapshot> getAllPatientsStream() {
  
  CollectionReference patientsCollection =
      FirebaseFirestore.instance.collection(CollectionNames.PATIENT_COLLECTION_NAME);

  return patientsCollection.snapshots();
}


Future<void> deletePatient(String patientId) async {
  try {
    // Retrieve the patient document
    DocumentSnapshot patientSnapshot = await FirebaseFirestore.instance
        .collection(CollectionNames.PATIENT_COLLECTION_NAME)
        .doc(patientId)
        .get();

    // Check if patient document exists
    if (patientSnapshot.exists) {
      // Get the appointments subcollection from the patient document
      QuerySnapshot appointmentsSnapshot = await patientSnapshot.reference
          .collection(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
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
      await patientSnapshot.reference.delete();
    }
  } catch (e) {
    // Handle any errors
    print('Error getting reports for appointments: $e');
  }
}



}

