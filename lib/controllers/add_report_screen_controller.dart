import 'package:get/get.dart';

class AddReportScreenControler extends GetxController {
  
  void addReport({
                  required String reasonForConsultation,
                  required String testsConducted,
                  required String diagnosis,
                  required String prescribedTreatment
                }){
    
    print("$reasonForConsultation \n$testsConducted \n$diagnosis \n$prescribedTreatment");

  }
}