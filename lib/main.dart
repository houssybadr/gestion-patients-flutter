import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Locale/Locale.dart';
import 'package:gestion_patients_flutter/Locale/Themes.dart';
<<<<<<< HEAD
import 'package:gestion_patients_flutter/bindings/initial_bindings.dart';
=======
import 'package:gestion_patients_flutter/controllers/add_appointment_controller.dart';
>>>>>>> 9eec2eceaf536431a111db454e26be71deb7dc48
import 'package:gestion_patients_flutter/controllers/add_report_screen_controller.dart';
import 'package:gestion_patients_flutter/controllers/apoitment_history_screen_controller.dart';
import 'package:gestion_patients_flutter/controllers/custom_text_field_contoller.dart';
import 'package:gestion_patients_flutter/controllers/dark_light_mode_controller.dart';
import 'package:gestion_patients_flutter/controllers/language_controller.dart';
import 'package:gestion_patients_flutter/routes/app_pages.dart';
import 'package:gestion_patients_flutter/screens/page_views_screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'controllers/authentification_controller.dart';
import 'controllers/buttomNav_Controller.dart';
import 'controllers/pendding_appointment_controller.dart';


void main() async {
await GetStorage.init(); 
  runApp(
    const GestionPatient()
    );
}

class GestionPatient extends StatelessWidget {
  const GestionPatient({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    Get.put(LanguageController());
    Get.put(DarkLightModeController());
<<<<<<< HEAD
=======
    Get.put(AuthentificationController());
    Get.put(AddAppointementController());
>>>>>>> 9eec2eceaf536431a111db454e26be71deb7dc48
    String currentLanguage = Get.find<LanguageController>().chosenLanguage;
    return GetMaterialApp(
      translations: myLocale(),
      locale: Locale(currentLanguage),
      theme: Themes.lightMode,
      darkTheme: Themes.darkMode,
      themeMode: Get.find<DarkLightModeController>().themMode,
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBindings(),
      initialRoute: '/mainScreen',
      getPages: AppPages.routes,
      
     
    );
  }
}
