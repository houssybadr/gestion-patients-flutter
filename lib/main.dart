import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Locale/Locale.dart';
import 'package:gestion_patients_flutter/Locale/Themes.dart';

import 'package:gestion_patients_flutter/controllers/dark_light_mode_controller.dart';
import 'package:gestion_patients_flutter/controllers/language_controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'controllers/authentification_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const GestionPatient());
}

class GestionPatient extends StatelessWidget {
  const GestionPatient({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(SessionVariablesController());
    Get.put(LanguageController());
    Get.put(DarkLightModeController());
    Get.put(AuthentificationController());

    String currentLanguage = Get.find<LanguageController>().chosenLanguage;
    return GetMaterialApp(
      translations: myLocale(),
      locale: Locale(currentLanguage),
      theme: Themes.lightMode,
      darkTheme: Themes.darkMode,
      themeMode: Get.find<DarkLightModeController>().themMode,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: AppPages.routes,
    );
  }
}
