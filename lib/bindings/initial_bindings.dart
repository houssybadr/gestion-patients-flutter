import 'package:get/get.dart';
import 'package:gestion_patients_flutter/controllers/dark_light_mode_controller.dart';
import 'package:gestion_patients_flutter/controllers/language_controller.dart';

class InitialBindings extends Bindings {
  InitialBindings() {
    print("*****************************\n=>InitialBindings constructor called\n****************************");
  }
  @override
  void dependencies() {
    Get.put(LanguageController());
    Get.put(DarkLightModeController());
  }
}
