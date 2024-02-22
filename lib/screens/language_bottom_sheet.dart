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
            decoration:const BoxDecoration(
              color:Color.fromARGB(255, 29, 29, 29),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding:const EdgeInsets.all(8),
              child: GetBuilder<LanguageController>(
                builder: (contoller) {
                  return ListView.builder(
                    itemCount: contoller.languges.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                          tileColor: Colors.transparent, 
                          textColor: const Color.fromARGB(201, 255, 255, 255), 
                          titleTextStyle:const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          title: Text(contoller.languges[index]['name'],), 
                          onTap: (){
                            //badal langue dial l'app hna a yassin :)
                             contoller.language = contoller.languges[index]['locale'];
                            
                            print(contoller.languges[index]['name']);
                             print(contoller.languges[index]['locale']);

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