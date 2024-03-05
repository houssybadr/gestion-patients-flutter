import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Button.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';
import 'package:get/get.dart';

import 'reset_password.dart';
import 'sign_up_screen.dart';

final _loginFormKey = GlobalKey<FormState>();
class LoginScreen extends StatelessWidget {

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const CustomAppBar(),
      backgroundColor:Theme.of(context).colorScheme.primary,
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
                 Hero(
                  tag: 'logo',
                   child: Row(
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
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 13,
                        fontFamily: AutofillHints.sublocality,
                        fontWeight: FontWeight.bold
                      ),
                      ),
                  ),

                  const SizedBox(height: 15,),

                  CustomTextField.email(
                    controller: null,
                  ),

                  const SizedBox(height: 15,),

                  CustomTextField.password(
                    controller: null,
                  ),
                  const SizedBox(height: 15,),
                  Row(
                    children: [
                      Expanded(child: Container()),
                      GestureDetector(
                          onTap:(){ 
                            Get.to(
                              ()=>const ResetPassword(),
                              transition: Transition.downToUp
                              );
                            },
                          child: Text(
                            "Mot de passe oublie?".tr,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontSize: 13,
                              fontFamily: AutofillHints.sublocality,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 25,),
                  Button(
                    onTap: (){
                      if( _loginFormKey.currentState!.validate()){
                        Get.offAll(
                          const HomeScreen(),
                          transition: Transition.rightToLeft,
                          duration: const Duration(milliseconds: 500)
                        );
                      }   
                    }, 
                    text: "Se connecter".tr, 
                    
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
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontSize: 12,
                          fontFamily: AutofillHints.sublocality,
                           fontWeight: FontWeight.bold
                        ),
                      ),
                        GestureDetector(
                          onTap:(){ 
                            Get.to(
                              ()=>const SignUpScreen(),
                              transition: Transition.downToUp,
                              duration:const Duration(milliseconds: 400)
                              );
                            
                          },
                          child:Text(
                             "Creer Compte".tr,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontSize: 13,
                              fontFamily: AutofillHints.sublocality,
                              fontWeight: FontWeight.bold
                              
                            ),
                          ),
                        ),
                        
                    ],
                  ),
                  const SizedBox(height: 15,),
                  
                ],
                )
              )
          ],
        ),
      ) ,
    );
  }
}

  

