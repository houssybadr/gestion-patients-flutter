// ignore_for_file: unnecessary_getters_setters

import 'dart:ui';

import 'package:get/get.dart';


class LanguageController extends GetxController{

  final List<String> languges=['Francais','Anglais','العربية'];

  void changeLanguage(String Lang){
    String codeLanguage='';
    switch (Lang) {
      case 'العربية':
        codeLanguage='ar';
        break;
      case 'Anglais':
        codeLanguage='en';
        break;
      case 'Francais':
        codeLanguage='fr';
        break;
    }
    Locale  appLocale = Locale(codeLanguage);
    Get.updateLocale(appLocale);
  }
  
}