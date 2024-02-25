 import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/language_controller.dart';
import 'package:get/get.dart';

class LangugeSheet{
  static void up(BuildContext context){
    showModalBottomSheet(
        context: context, 
        builder: (BuildContext context){
          return Container(
            height: MediaQuery.of(context).size.height * 0.25,
            decoration: BoxDecoration(
              color:Theme.of(context).colorScheme.primary,
              borderRadius:const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding:const EdgeInsets.all(8),
              child: GetBuilder<LanguageController>(
                builder: (contoller) {
                  return ListView.builder(
                    itemCount: contoller.languages.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                          tileColor: Colors.transparent, 
                          textColor: Theme.of(context).colorScheme.onPrimary, 
                          titleTextStyle:const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          title: Text(contoller.languages[index]['name'],), 
                          onTap: (){
                            contoller.language = contoller.languages[index]['locale'];
                            Navigator.pop(context);
                          }
                        );
                    },
                  );
                }
              ),
            ),
          );
        }
    );
  }
  
 
  
}