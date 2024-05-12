import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/nurse.dart';
import 'collections_names.dart';

class NurseDao {
  late CollectionReference _nurses;
  NurseDao(){
    _nurses=FirebaseFirestore.instance
    .collection(CollectionNames.NURSE_COLLECTION_NAME)
    .withConverter<Nurse>(
      fromFirestore: (snapshot,_)=>Nurse.fromJson(snapshot.data() as Map<String,dynamic>), 
      toFirestore: (nurse,_)=>nurse.toJson()
    );
  }

  Stream<DocumentSnapshot> getNurseSnapshot(String documentId){
    return _nurses.doc(documentId).snapshots();
  }

  Future<Nurse> getNurse(String documentId) async{
    final snapshot = await _nurses.doc(documentId).get();
    return snapshot.data() as Nurse;
  }

  Future<void> addnurse({required Nurse nurse}) async{
    await _nurses.add(nurse);
  }

  Future<bool> emailExists({required String email}) async{
    QuerySnapshot nurseSnapshot=await _nurses.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    if(nurseSnapshot.docs.isNotEmpty){
       return true;
    }
    return false;
  }

  Future<String> getNurseId({required String email}) async{
    QuerySnapshot nurseSnapshot=await _nurses.where('email',isEqualTo: email).get(const GetOptions(source: Source.server));
    return nurseSnapshot.docs.first.id;
  }

  Stream<QuerySnapshot> getAllNursessStream() {
  
    CollectionReference nursesCollection =
        FirebaseFirestore.instance.collection(CollectionNames.NURSE_COLLECTION_NAME);

    return nursesCollection.snapshots();
  }

  Future<void> deleteNurse(String nurseId) async{
    final CollectionReference nursesCollection = FirebaseFirestore.instance.collection(CollectionNames.NURSE_COLLECTION_NAME);
    try {
      await nursesCollection.doc(nurseId).delete();
    } catch (e) {
      throw Exception('Failed to delete nurse: $e');
    }
  }
}