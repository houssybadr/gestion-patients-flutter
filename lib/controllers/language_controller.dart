import 'package:get/get.dart';


class LanguageController extends GetxController{

  final List<String> languges=['Francais','Anglais','العربية'];

  String _choosedLanguage='';
  
  void set (String choosedLanguage)=> _choosedLanguage=choosedLanguage;
  String get choosedLanguage=>_choosedLanguage;
}