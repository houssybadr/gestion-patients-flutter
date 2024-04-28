import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:gestion_patients_flutter/controllers/add_appointment_controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:get/get.dart';

final _addAppointemenFormKey = GlobalKey<FormState>();

// ignore: must_be_immutable
class AddAppointementScreen extends GetView {
  late TextEditingController _datecontroller;
  late TextEditingController _namecontroller;
  late TextEditingController _prenomcontroller;

  AddAppointementScreen({super.key}) {
    _datecontroller = TextEditingController();
    _namecontroller = TextEditingController();
    _prenomcontroller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_addAppointemenFormKey.currentState!.validate()) {
           if(Get.find<SessionVariablesController>().isPatient()){
              if(Get.parameters['appoitmentId']!.isNotEmpty){
                
              }
           }else{

           }
          }
        },
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: Icon(
          Icons.save,
          color: Colors.deepPurple.shade100,
        ),
      ),
      body: Form(
          key: _addAppointemenFormKey,
          child: Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                bottom: 7),
            child: ListView(
              children: [
                Title(
                    color: Theme.of(context).colorScheme.onBackground,
                    child: Text(
                      '40'.tr,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    )),
                const SizedBox(
                  height: 20,
                ),
                CustomTextField.nom(controller: _namecontroller),
                const SizedBox(
                  height: 20,
                ),
                CustomTextField.prenom(controller: _prenomcontroller),
                const SizedBox(
                  height: 20,
                ),
                CustomTextField.date(controller: _datecontroller),
                /* const SizedBox(height: 20,),
              DropdownButton(
                hint: const Text('Please choose a location'),
                value: Get.find<AddAppointementController>().selecteddepartment,
                items: Get.find<AddAppointementController>().departmets.map((dep) {
                    return DropdownMenuItem(
                      value: dep,
                      child: Text(dep),
                    );
                  }).toList(),
                onChanged: (newvalue){
                  Get.find<AddAppointementController>().changetheselected(newvalue);
                }
              ), */
                /* const SizedBox(height: 20,),
              DropdownButton(
                hint: const Text('Please choose the appointment kind'),
                value: Get.find<AddAppointementController>().selectedkind,
                items: Get.find<AddAppointementController>().appointkinds.map((kind) {
                    return DropdownMenuItem(
                      value: kind,
                      child: Text(kind),
                    );
                  }).toList(),
                onChanged: (newvalue){
                  Get.find<AddAppointementController>().changetheselectedkind(newvalue);
                }
              ), */
              ],
            ),
          )),
    );
  }
}
