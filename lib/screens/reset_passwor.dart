import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:get/get.dart';
import '../Widgets/Button.dart';
import '../Widgets/app_bar.dart';

final _resetFormKey = GlobalKey<FormState>(); 

class ResetPassword extends StatelessWidget {
  const ResetPassword({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 29, 29, 29),
      appBar:const CustomAppBar(color: Color.fromARGB(255, 29, 29, 29),),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.height * 0.03,
          vertical: MediaQuery.of(context).size.height * 0.02
        ),
        child: ListView(
          
          children: [
             Row(
              children: [
                Expanded(
                  child: Image(
                    image:const AssetImage('images/email.png'),
                    height: MediaQuery.of(context).size.height * 0.38,

                  )
                )
              ],
            ),
           
            
        
            Form(
              key: _resetFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      "Veuillez saisir votre email".tr,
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
                    controller: null, 
                    textColor: Colors.white
                  ),
                  const SizedBox(height: 15,),
                  Button(
                    onTap: () {
                      if (_resetFormKey.currentState != null) {
                        _resetFormKey.currentState!.validate();
                      }
                    },
                    text: "Envoyer".tr, 
                    color: const Color.fromARGB(158, 130, 111, 255), 
                    height: 50, 
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
