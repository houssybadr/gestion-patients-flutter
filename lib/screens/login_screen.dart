import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Button.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:gestion_patients_flutter/controllers/authentification_controller.dart';
import 'package:get/get.dart';

import 'reset_password.dart';
import 'sign_up_screen.dart';

final _loginFormKey = GlobalKey<FormState>();
// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {

  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  LoginScreen({super.key}){
    _emailController=TextEditingController();
    _passwordController=TextEditingController();
  }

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
                    controller: _emailController,
                  ),

                  const SizedBox(height: 15,),

                  CustomTextField.password(
                    controller: _passwordController,
                  ),
                  const SizedBox(height: 15,),
                  Row(
                    children: [
                      Expanded(child: Container()),
                      GestureDetector(
                          onTap:(){ 
                            Get.to(
                              ()=> ResetPassword(),
                              transition: Transition.fadeIn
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
                      if(_loginFormKey.currentState!.validate()){
                        Get.find<AuthentificationController>().login(
                          context: context,
                          email:_emailController.text,
                          password:_passwordController.text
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
                              ()=>SignUpScreen(),
                              transition: Transition.fadeIn,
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

  

