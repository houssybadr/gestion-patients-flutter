import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/custom_text_field_contoller.dart';
import 'package:gestion_patients_flutter/screens/login_screen.dart';
import 'package:get/get.dart';


void main() {


  runApp(
    GestionPatient()
    );
}

class GestionPatient extends StatelessWidget{
const  GestionPatient({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TextFieldController());
    return  GetMaterialApp(
      textDirection: TextDirection.ltr,
      theme: ThemeData(useMaterial3: true),
      debugShowCheckedModeBanner: false,
      home:const LoginScreen(),
    );
  }

  
}
