import 'package:gestion_patients_flutter/controllers/add_report_screen_controller.dart';
import 'package:get/get.dart';

class AddReportScreenBinding extends Bindings {

  @override
  void dependencies(){
    Get.lazyPut<AddReportScreenControler>(() => AddReportScreenControler());

  }
  
}