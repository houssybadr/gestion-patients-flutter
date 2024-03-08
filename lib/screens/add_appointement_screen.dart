import 'package:flutter/material.dart';
import 'package:get/get.dart';

final _addAppointemenFormKey= GlobalKey<FormState>();

class AddAppointement extends StatelessWidget {
  const AddAppointement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed:(){
          if(_addAppointemenFormKey.currentState!.validate()){
              Get.back();
          }
        } ,
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: Icon(Icons.save,color: Colors.deepPurple.shade100,),
      ),
      body: Form(
        key: _addAppointemenFormKey,
        child:Padding(
          padding:  EdgeInsets.only(
            left: MediaQuery.of(context).size.height * 0.02,
            right: MediaQuery.of(context).size.height * 0.02,
            bottom: 7
          ),
          child: ListView(
            children: 
            [
              Title(
                color: Theme.of(context).colorScheme.onBackground, 
                child: Text(
                  '40'.tr,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ),
            ],
          ),
        )
      ),
    );
  }
}