// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../dao/authentification_dao.dart';
import '../screens/alert_dialog.dart';

class AuthentificationController extends GetxController {

  //************************************
  //Login Function 
  //***************************
  Future<void> login({required BuildContext context,required String email,required String password}) async {
    try {
      showDialog(
        context: context
        , builder: (context){
          return  Center(child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.secondary,
          ),);
        },
        barrierDismissible: false
      );
      await AuthentificationDao.login(email: email.trim(), password: password.trim());
      Navigator.pop(context);
      Get.offAllNamed(
        '/mainScreen',
      );
      
    }on FirebaseAuthException catch (e) {
      Navigator.pop(context);

      if(e.code=="invalid-credential"){
        CustomAlertDialog.show(
          onTap: () {
            Navigator.pop(context);
            Get.back();
          },
          type: AlertType.warning,
          context: context, 
          message:  "mot de passe ou email incorrecte"
        );
      }
      else{
        CustomAlertDialog.show(
          type: AlertType.warning,
          context: context, 
          message:  "un probleme est survenu", 
          onTap: () { 
             Navigator.pop(context);
          }
        );
      }
    }
  }

  //************************************
  //SignUp Function 
  //***************************
  Future<void> signUp({
                required BuildContext context,
                required String firstName,
                required String lastName,
                required String id,
                required String email,
                required String password,
                required String phoneNumber,
                required String confirmationPassword
              } 
              ) async
  {
    try {

      if(password!=confirmationPassword){
        throw Exception("Confirmation-password-invalid");
      }

      showDialog(
        context: context
        , builder: (context){
          return Center(child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.secondary,
          ),);
        },
        barrierDismissible: false
      );

      

      await AuthentificationDao.signUp(
        firstName: firstName.trim(), 
        lastName: lastName.trim(), 
        id: id.trim(), 
        email: email.trim(), 
        password: password.trim(), 
        phoneNumber: phoneNumber.trim(),
      );

      Navigator.pop(context);
      CustomAlertDialog.show(
          context: context, 
          message:  "Done".tr, 
          type: AlertType.comfirmation, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
    } on FirebaseAuthException catch(e){
      Navigator.pop(context);
      if(e.code=="email-already-in-use"){
        CustomAlertDialog.show(
          context: context, 
          message:  "email-already-in-use", 
          type: AlertType.warning, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
        }else if(e.code=="invalid-email"){
        CustomAlertDialog.show(
          context: context, 
          message:  "invalid-email", 
          type: AlertType.warning, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
      }else{
        CustomAlertDialog.show(
          context: context, 
          message:  "Un probleme est survenu veulliez ressayer ulterierement", 
          type: AlertType.comfirmation, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
      }
    }
    on Exception catch(e){
      if(e.toString()=="Exception: Confirmation-password-invalid"){
        CustomAlertDialog.show(
          context: context, 
          message:  "46".tr, 
          type: AlertType.warning, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
      }
      if(e.toString()=="Exception: invalid-email"){
        Navigator.pop(context);
        CustomAlertDialog.show(
          context: context, 
          message:  "EmailNotFunctional", 
          type: AlertType.warning, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
      }
    }
  }

  //************************************
  //ResetPassword Function 
  //***************************
  Future<void> resetPassword({required String email,required BuildContext context}) async{
    try {

      showDialog(
        context: context
        , builder: (context){
          return  Center(child: CircularProgressIndicator(
            color: Theme.of(context).colorScheme.secondary,
          ),);
        },
        barrierDismissible: false
      );

      await AuthentificationDao.resetPassword(email: email);

      Navigator.pop(context);

      CustomAlertDialog.show(
          context: context, 
          message:  "Done".tr, 
          type: AlertType.comfirmation, 
          onTap: () { 
            Navigator.pop(context);
            Get.back();
          }
      );

    }catch (e) {
      Navigator.pop(context);
      if(e.toString()=='ERROR_USER_NOT_FOUND'){
        CustomAlertDialog.show(
          context: context, 
          message:  "46".tr, 
          type: AlertType.warning, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
      }
      else{
        CustomAlertDialog.show(
          context: context, 
          message:  "Un probleme est survenu. Ressayer une autre fois".tr, 
          type: AlertType.warning, 
          onTap: () { 
            Navigator.pop(context);
          }
        );
      }
    }
  }

}