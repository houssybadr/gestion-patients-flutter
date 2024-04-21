
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_patients_flutter/dao/collections_names.dart';
import 'package:gestion_patients_flutter/models/report.dart';




class ReportDao{

  late CollectionReference _reports;

  ReportDao({required String patientId,required String appointementId}){
    _reports=FirebaseFirestore.instance
    .collection(CollectionNames.PATIENT_COLLECTION_NAME)
    .doc(patientId)
    .collection(CollectionNames.APPOINTEMENT_COLLECTION_NAME)
    .doc(appointementId)
    .collection(CollectionNames.REPORT_COLLECTION_NAME)
    .withConverter<Report>(
      fromFirestore: ((snapshots, _) =>Report.fromJson(snapshots.data()) ), 
      toFirestore: (report,_)=>report.toJson()
    );
  }

  Future<Report?> getReport() async{
    QuerySnapshot querySnapshot = await _reports.limit(1).get();
    if(querySnapshot.docs.isNotEmpty) return querySnapshot.docs.first.data()! as Report?;
    return null;

  }

  Future<void> addReports(Report report) async{
    await _reports.add(report);
  }


}