import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Button.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:get/get.dart';

import 'reset_passwor.dart';
import 'sign_up_screen.dart';

final _loginFormKey = GlobalKey<FormState>();
class LoginScreen extends StatelessWidget {

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const CustomAppBar(color:  Color.fromARGB(255, 29, 29, 29)),
      backgroundColor:const  Color.fromARGB(255, 29, 29, 29),
      body:Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.height * 0.03,
          vertical: MediaQuery.of(context).size.height * 0.02
          ),
        child: ListView(
          children: 
           [
           
            Column(
              children: [
                 Row(
                  children :
                  [ 
                    Expanded(
                      child: Image(
                        height: MediaQuery.of(context).size.height * 0.38,
                        image:const AssetImage('images/image1.png'),
                      )
                    ),
                  ] 
                ),
              ],
            ),
             SizedBox(height:MediaQuery.of(context).size.height * 0.06),
            Form(
               key: _loginFormKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: 
                [
                   Center(
                    child: Text(
                      "Veuillez Saisir vos information".tr,
                      style:const TextStyle(
                        color: Color.fromARGB(201, 255, 255, 255),
                        fontSize: 13,
                        fontFamily: AutofillHints.sublocality,
                        fontWeight: FontWeight.bold
                      ),
                      ),
                  ),

                  const SizedBox(height: 15,),

                  CustomTextField.email(
                    textColor: Colors.white,
                    controller: null,
                  ),

                  const SizedBox(height: 15,),

                  CustomTextField.password(
                    textColor: Colors.white,
                    controller: null,
                  ),

                  const SizedBox(height: 25,),
                  Button(
                    onTap: (){
                      _loginFormKey.currentState!.validate();
                    }, 
                    text: "Se connecter".tr, 
                    color: const Color.fromARGB(158, 130, 111, 255), 
                    height: 50, 
                  ),

                  const SizedBox(height: 15,),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: 
                    [
                      Text(
                       "Vous n'avez pas de compte ?".tr,
                        style: TextStyle(
                          color: Color.fromARGB(232, 255, 255, 255),
                          fontSize: 12,
                          fontFamily: AutofillHints.sublocality,
                        ),
                      ),
                        GestureDetector(
                          onTap:(){ Get.to(()=>const SignUpScreen());},
                          child:Text(
                             "Creer Compte".tr,
                            style: TextStyle(
                              color: Color.fromARGB(255, 109, 68, 180),
                              fontSize: 13,
                              fontFamily: AutofillHints.sublocality,
                              fontWeight: FontWeight.bold
                              
                            ),
                          ),
                        ),
                        
                    ],
                  ),
                  const SizedBox(height: 15,),
                  Center(
                    child: GestureDetector(
                            onTap:(){ Get.to(()=>const ResetPassword());},
                            child: Text(
                              "Mot de passe oublie?".tr,
                              style: TextStyle(
                                color: Color.fromARGB(255, 109, 68, 180),
                                fontSize: 13,
                                fontFamily: AutofillHints.sublocality,
                                fontWeight: FontWeight.bold
                              ),
                            ),
                          ),
                  ),
                ],
                )
              )
          ],
        ),
      ) ,
    );
  }
}

  

