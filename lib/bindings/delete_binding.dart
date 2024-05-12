import 'package:gestion_patients_flutter/controllers/delete_controller.dart';
import 'package:get/get.dart';

class DeleteBinding extends Bindings{
  @override
  void dependencies(){
    Get.put(DeleteController());
  }
}