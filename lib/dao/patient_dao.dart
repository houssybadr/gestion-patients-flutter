import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/dao/collections_names.dart';

class PatientDao {
  late CollectionReference patients;
  PatientDao(){
    patients = FirebaseFirestore.instance.collection(CollectionNames.PATIENT_COLLECTION_NAME);
  }
    

  //add Patient
   Future<void> addPatient({required email}) async{

      await patients.add({
      'email':'bad.houssy@gmail.com',
      'cin':'T112233',
      'nom':'houssy',
      'prenom':'badr',
      'numero_telephone':'0662390036',
      'sexe':'home'
    });
 
       

  }

  //email verification
  Future<bool> emailExists({required String email}) async{
    QuerySnapshot patientSnapshot=await patients.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    if(patientSnapshot.docs.isNotEmpty){
       return true;
    }
    return false;
  }

}