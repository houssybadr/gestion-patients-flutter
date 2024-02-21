import 'dart:math';

import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Button.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:gestion_patients_flutter/screens/language_bottom_sheet.dart';
import 'package:get/get.dart';

import 'reset_passwor.dart';
import 'sign_up_screen.dart';

final _formKey = GlobalKey<FormState>();
class LoginScreen extends StatelessWidget {

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const  Color.fromARGB(255, 29, 29, 29),
      body:Padding(
        padding:const  EdgeInsets.symmetric(horizontal: 30.0,vertical: 20),
        child: ListView(
          children: 
           [
            Row(
              children:
              [
                Expanded(
                  child: Container()
                ) ,
                IconButton(
                  onPressed: (){LangugeSheet.up(context);},
                  icon: const Icon(Icons.language_sharp),
                  iconSize: 30,
                  color: Colors.grey,
                )
              ],
            ),
            
            const SizedBox(height:20),
            const Column(

              children: [
                 Row(
                  children :
                  [ 
                    Expanded(
                      child: Image(
                        image: AssetImage('images/image1.png'),
                      )
                    ),
                  ] 
                ),
              ],
            ),
            const SizedBox(height:50),
            Form(
               key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: 
                [
                  const Center(
                    child: Text(
                      "Veuillez Saisir vous information",
                      style: TextStyle(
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
                    onTap: (){_formKey.currentState!.validate();}, 
                    text: "Se connecter", 
                    color: Color.fromARGB(158, 130, 111, 255), 
                    height: 50, 
                  ),

                  const SizedBox(height: 15,),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: 
                    [
                      const Text(
                        'Vous n\'avez pas de compte? ',
                        style: TextStyle(
                          color: Color.fromARGB(232, 255, 255, 255),
                          fontSize: 12,
                          fontFamily: AutofillHints.sublocality,
                        ),
                      ),
                        GestureDetector(
                          onTap:(){ Get.to(()=>const SignUpScreen());},
                          child:const Text(
                            'Creer un ',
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
                            child:const Text(
                              'Mot de passe oublie? ',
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
  void showLanguageSelection(BuildContext context) {
    final List<String> languages = ['English', 'French', 'العربية']; // Liste des langues prises en charge

    // Afficher le menu de sélection de langue
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),   
             color: const  Color.fromARGB(255, 29, 29, 29),

          ),
          height: min(200, MediaQuery.of(context).size.height * 0.5),
          child: ListView.builder(
            
            itemCount: languages.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                title: Text(languages[index],style:const TextStyle(color: Colors.white),),
                onTap: () {
                  
                  Navigator.pop(context); 
                },
              );
            },
          ),
        );
      },
    );
  }
}

  

