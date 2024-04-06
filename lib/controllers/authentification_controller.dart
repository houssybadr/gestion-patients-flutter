import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/screens/page_views_screen.dart';
import 'package:get/get.dart';

import '../screens/alert_dialog.dart';

class AuthentificationController extends GetxController {

  void login({required BuildContext context,required String email,required String password}){
    try {
      print("email: $email\npassword: $password");
      Get.offAll(
        ()=>const MainScreen(),
        transition: Transition.rightToLeft,
        duration: const Duration(milliseconds: 500)
      );
    // ignore: empty_catches
    } catch (e) {
      
    }
  }

   void signUp({
                required BuildContext context,
                required String firstName,
                required String lastName,
                required String id,
                required String email,
                required String password,
                required String phoneNumber,
                required String confirmationPassword
              }
              )
  {
    try {
      print("firstName: $firstName \nlastName: $lastName \nid: $id \nPhoneNumber: $phoneNumber\nemail: $email \npassword: $password \ncomfirmationPassword: $confirmationPassword");
      if(password!=confirmationPassword){
        throw Exception("ConfirmationPasswordInvalid");
      }

    
    } on Exception catch(e){
      if(e.toString()=="Exception: ConfirmationPasswordInvalid"){
        CustomAlertDialog.show(
          context: context, 
          message:  "46".tr
        );
      }
    }
  }

  void resetPassword(String email){
    print("email: $email");
    try {
      
    // ignore: empty_catches
    } catch (e) {
      
    }
  }

}