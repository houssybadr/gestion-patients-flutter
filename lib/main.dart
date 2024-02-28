import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Locale/Locale.dart';
import 'package:gestion_patients_flutter/Locale/Themes.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';
import 'package:gestion_patients_flutter/controllers/custom_text_field_contoller.dart';
import 'package:gestion_patients_flutter/controllers/dark_light_mode_controller.dart';
import 'package:gestion_patients_flutter/controllers/language_controller.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';
import 'package:gestion_patients_flutter/screens/login_screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';


void main() async {
await GetStorage.init(); // hady kan stock biha ay laungage tselectat bch fch dir refrech myrj3ch l device laungage 
  runApp(
    GestionPatient()
    );
}

class GestionPatient extends StatelessWidget {
  const GestionPatient({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(BottomNavBarController());
    Get.put(TextFieldController());
    Get.put(LanguageController());
    Get.put(DarkLightModeController());
    String currentLanguage = Get.find<LanguageController>().chosenLanguage;
    return GetMaterialApp(
      translations: myLocale(),
      locale: Locale(currentLanguage),
      theme: Themes.lightMode,
      darkTheme: Themes.darkMode,
      themeMode: Get.find<DarkLightModeController>().themMode,
      debugShowCheckedModeBanner: false,
      home:  HomeScreen(),
    );
  }
}
