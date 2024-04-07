import 'package:gestion_patients_flutter/controllers/authentification_controller.dart';

import 'package:get/get.dart';

import '../controllers/custom_text_field_contoller.dart';


class AuthentificationBindings extends Bindings {

  @override
  void dependencies(){
    Get.put<AuthentificationController>(AuthentificationController());
    Get.lazyPut<CustomTextFieldController>(() => CustomTextFieldController());
    
  }
  
}