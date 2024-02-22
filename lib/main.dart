import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/custom_text_field_contoller.dart';
import 'package:gestion_patients_flutter/controllers/language_controller.dart';
import 'package:gestion_patients_flutter/screens/login_screen.dart';
import 'package:get/get.dart';

import 'Locale/Locale.dart';


void main() {

//2
  runApp(
    GestionPatient()
    );
}

class GestionPatient extends StatelessWidget{
const  GestionPatient({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TextFieldController());
    Get.put(LanguageController());
    return  GetMaterialApp(
      translations: myLocale(),
      theme: ThemeData(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home:const LoginScreen(),
    );
  }

  
}
