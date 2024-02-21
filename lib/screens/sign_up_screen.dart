import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Button.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:gestion_patients_flutter/screens/language_bottom_sheet.dart';
import 'package:get/get.dart';

import 'login_screen.dart';

final _formKey = GlobalKey<FormState>();
class SignUpScreen extends StatelessWidget {

  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const  Color.fromARGB(255, 29, 29, 29),
      body:Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.height * 0.03,
          vertical: MediaQuery.of(context).size.height * 0.02
          ),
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
             Column(
              children: [
                 Row(
                  children :
                  [ 
                    Expanded( 
                      child: Image(
                        image:const AssetImage('images/image1.png'),
                       height: MediaQuery.of(context).size.height * 0.2,

                      )
                    ),
                  ] 
                ),
              ],
            ),
            SizedBox(height:MediaQuery.of(context).size.height * 0.02),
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

                  Row(
                    children: 
                    [
                      Expanded(
                        //nom----------------------
                        child: CustomTextField.nom(
                          controller: null,
                          textColor: Colors.white,
                        )
                      ),
                      const SizedBox(width: 10,),             
                      Expanded(
                        //prnom-----------------------/
                        child: CustomTextField.prenom(
                          controller: null,
                          textColor: Colors.white,
                        )
                      ),
                    ],
                  ),
                  //email--------------------/
                  const SizedBox(height: 15,),
                  CustomTextField.email(
                    textColor: Colors.white,
                    controller: null,
                  ),
                  //numero-------------------/
                  const SizedBox(height: 15,),
                  CustomTextField.phone(
                    textColor: Colors.white,
                    controller: null,
                  ),
                  //mot de passe ------------/
                  const SizedBox(height: 15,),
                  CustomTextField.password(
                    textColor: Colors.white,
                    controller: null,
                  ),
                  //mot de passe ------------/
                  const SizedBox(height: 15,),
                  CustomTextField.password(
                    textColor: Colors.white,
                    controller: null,
                  ),
                  const SizedBox(height: 25,),
                  Button(
                    onTap: (){_formKey.currentState!.validate();}, 
                    text: "S'idnetifier", 
                    color: Color.fromARGB(158, 130, 111, 255), 
                    height: 50, 
                  ),

                  const SizedBox(height: 15,),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: 
                    [
                      const Text(
                        'Vous avez dèja un compte ? ',
                        style: TextStyle(
                          color: Color.fromARGB(232, 255, 255, 255),
                          fontSize: 12,
                          fontFamily: AutofillHints.sublocality,
                        ),
                      ),
                        GestureDetector(
                          onTap:(){ Get.offAll(()=>const LoginScreen());},
                          child:const Text(
                            'S \'identifier ',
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
                ],
                )
              )
          ],
        ),
      ) ,
    );
  }
  
  
}

  

