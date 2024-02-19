import 'package:flutter/material.dart';
import 'package:get/get.dart';

class mylocalController extends GetxController{

   
  void changeLang(String codeLang){
    Locale  appLocale = Locale(codeLang);
    Get.updateLocale(appLocale);
  }
}