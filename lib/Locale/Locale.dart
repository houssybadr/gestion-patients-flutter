import 'package:get/get_navigation/src/root/internacionalization.dart';

class myLocale implements Translations {
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    'ar' : {
      '1' : "مرحبا",
      '2' : "العربية",
      '3' :  "الإنجليزية" ,
      '4' : "فرنسي"
   
    },
    'en' : {
      '1' : "HELLO",  
      '2' : "Arabic",
      '3' : "English",
      '4' : "French"
    },
    'fr' : {
      '1' : "BONJOUR",
      '2' : "Arabic",
      '3' : "Anglais",
      '4' :  "Français"
      }
    };
}