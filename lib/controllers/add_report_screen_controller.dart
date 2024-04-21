// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/dao/report_dao.dart';
import 'package:gestion_patients_flutter/models/report.dart';
import 'package:gestion_patients_flutter/screens/alert_dialog.dart';
import 'package:get/get.dart';

class AddReportScreenControler extends GetxController {

  late ReportDao _reportDao;



  Future<void> addReport(
      {
        required String reasonForConsultation,
        required String testsConducted,
        required String diagnosis,
        required String prescribedTreatment,
        required String patientId,
        required String appointementId,
        required BuildContext context
      }) async{

      try{
        _reportDao=ReportDao(
      patientId: patientId,
      appointementId: appointementId
    );

        showDialog(
          context: context,
          builder: (context) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).colorScheme.secondary,
              ),
            );
          },
          barrierDismissible: false);

        await _reportDao.addReports(Report(
          diagnisis: diagnosis, 
          exams: testsConducted, 
          treatement: prescribedTreatment, 
          reason: reasonForConsultation
      ));
      
      Navigator.pop(context);

      CustomAlertDialog.show(
          context: context,
          message: "65".tr,
          type: AlertType.comfirmation,
          onTap: () {
            Navigator.pop(context);
            Navigator.pop(context);
          });
        
     

    }catch(e){
       Navigator.pop(context);
        CustomAlertDialog.show(
            type: AlertType.warning,
            context: context,
            message: "58".tr,
            onTap: () {
              Navigator.pop(context);
            });
    }
  }
}
