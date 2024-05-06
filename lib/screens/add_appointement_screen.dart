import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:gestion_patients_flutter/controllers/add_appointment_controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:get/get.dart';

final _addAppointemenFormKey = GlobalKey<FormState>();

// ignore: must_be_immutable
class AddAppointementScreen extends GetView {
  late TextEditingController _datecontroller;
  late TextEditingController _emailcontroller;

  AddAppointementScreen({super.key}) {
    _datecontroller = TextEditingController();
    _emailcontroller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    final appointmnetId = Get.parameters['appointmentId'];
    //final patientid = Get.parameters['patientId'];
    return Scaffold(
      appBar: AppBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_addAppointemenFormKey.currentState!.validate()) {
           if(Get.find<SessionVariablesController>().isPatient()){
              if(appointmnetId == null){
                Get.find<AddAppointementController>().patientaddappointment(
                  context: context,
                  date: _datecontroller.text,
                );
              }else{
                Get.find<AddAppointementController>().modifyappointmentforpatient(
                  context, 
                  _datecontroller.text, 
                  appointmnetId
                );
              }
           }else{
              if(appointmnetId == null){
                Get.find<AddAppointementController>().doctoraddappointment(
                  context: context,
                  email: _emailcontroller.text,
                  date: _datecontroller.text,
                );
              }else{
                /* Get.find<AddAppointementController>().schedualanotherappoint(
                  context: context, 
                  patientID: patientid, 
                  date: _emailcontroller.text
                ); */
              }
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
                CustomTextField.date(
                  controller: _datecontroller
                ),
                const SizedBox(
                  height: 20
                ),
                /***************************/
                appointmnetId == null
                ?GetBuilder<AddAppointementController>(
                  builder: (addappcontr){
                    return InputDecorator(
                       decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton(
                          hint: const Text('Please choose a department'), // translation
                          value: addappcontr.selecteddepartment,
                          items: addappcontr.departmets.map((dep) {
                              return DropdownMenuItem(
                                value: dep,
                                child: Text(dep),
                              );
                            }).toList(),
                          onChanged: (newvalue){
                            addappcontr.changetheselected(newvalue);
                          }
                        ),
                      ),
                    );
                  }
                )
                :const SizedBox(
                  height: 20,
                ),
                /***************************/
                const SizedBox(
                  height: 20,
                ),
                appointmnetId == null
                ?GetBuilder<AddAppointementController>(
                  builder: (addappcontr2){
                    return InputDecorator(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton(
                          isDense: true,
                          hint: const Text('Please choose the appointment kind'), // translation
                          value: addappcontr2.selectedkind,
                          items: addappcontr2.appointkinds.map((kind) {
                              return DropdownMenuItem(
                                value: kind,
                                child: Text(kind),
                              );
                            }).toList(),
                          onChanged: (newvalue){
                            addappcontr2.changetheselectedkind(newvalue);
                          }
                        ),
                      ),
                    );
                  }
                )
                :const SizedBox(
                  height: 20,
                ),
                const SizedBox(
                  height: 20,
                ),
                Get.find<SessionVariablesController>().isDoctor() && appointmnetId == null
                ?CustomTextField.email(
                  controller: _emailcontroller
                )
                :const SizedBox(
                  height: 20,
                ),
              ],
            ),
          )),
    );
  }
}
