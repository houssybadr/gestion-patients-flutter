// ignore_for_file: unnecessary_getters_setters

import 'package:get/get.dart';


class LanguageController extends GetxController{

  final List<String> languges=['Francais','Anglais','العربية'];

  String _choosedLanguage='';
  
  set choosedLanguage(String choosedLanguage )=> _choosedLanguage=choosedLanguage;
  String get choosedLanguage=>_choosedLanguage;
}