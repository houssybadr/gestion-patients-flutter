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
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Theme.of(context).colorScheme.primary,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_addAppointemenFormKey.currentState!.validate()) {
            if (Get.find<SessionVariablesController>().isPatient()) {
              final appointmnetId = Get.parameters['appointmentId'];
              if (appointmnetId == null) {
                Get.find<AddAppointementController>().patientaddappointment(
                  context: context,
                  date: _datecontroller.text,
                );
              } else {
                Get.find<AddAppointementController>().modifyappointmentforpatient(
                  context,
                  _datecontroller.text,
                  appointmnetId,
                );
              }
            } else {
              if (Get.find<SessionVariablesController>().isDoctor()) {
                final patientID = Get.parameters['patientId'];
                if (patientID == null) {
                  Get.find<AddAppointementController>().doctoraddappointment(
                    context: context,
                    email: _emailcontroller.text,
                    date: _datecontroller.text,
                  );
                } else {
                  Get.find<AddAppointementController>().schedualanotherappoint(
                    context: context,
                    patientID: patientID,
                    date: _datecontroller.text
                  );
                }
              } else {
                final appointmnetId = Get.parameters['appointmentId'];
                final patientID = Get.parameters['patientId'];
                if (patientID == null) {
                  if (appointmnetId == null) {
                    Get.find<AddAppointementController>().nurseaddappointment(
                      context: context,
                      email: _emailcontroller.text,
                      date: _datecontroller.text,
                    );
                  }else{
                    Get.find<AddAppointementController>().modifyappointmentfornurse(
                      context,
                      _datecontroller.text,
                      appointmnetId,
                    );
                  }
                  
                } else {
                  Get.find<AddAppointementController>().schedualanotherappointnurse(
                    context: context,
                    patientID: patientID,
                    date: _datecontroller.text
                  );
                }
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
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Render web version
            return _buildWebAddAppointment(context);
          } else {
            // Render mobile version
            return _buildMobileaddapoinmnet(context);
          }
        },
      ),
    );
  }

  Widget _buildMobileaddapoinmnet(BuildContext context) {
    final appointmnetId = Get.parameters['appointmentId'];
    final patientID = Get.parameters['patientId'];
    return Form(
      key: _addAppointemenFormKey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Title(
              color: Theme.of(context).colorScheme.onBackground,
              child: appointmnetId == null
              ?Text(
                '40'.tr,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              )
              :Text(
                'change appointment'.tr,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField.date(
              controller: _datecontroller,
            ),
            const SizedBox(height: 20),
            /***************************/
            (appointmnetId == null && patientID == null) && !Get.find<SessionVariablesController>().isDoctor()
            ? GetBuilder<AddAppointementController>(
                builder: (addappcontr) {
                  return InputDecorator(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        hint:  Text("Please choose a department".tr), // translation
                        value: (addappcontr.selecteddepartment=="ophtalmologie")
                          ?'81'.tr
                          :(addappcontr.selecteddepartment=="cardiologie")
                            ?'82'.tr
                            :(addappcontr.selecteddepartment=="gynécologie")
                              ?'83'.tr
                              :'84'.tr,
                        items: addappcontr.departmets.map((dep) {
                          return DropdownMenuItem(
                            value: dep,
                            child: Text(dep),
                          );
                        }).toList(),
                        onChanged: (newvalue) {
                          addappcontr.changetheselected(newvalue);
                        },
                      ),
                    ),
                  );
                },
              )
            : const SizedBox(height: 0),
            /***************************/
            const SizedBox(height: 20),
            appointmnetId == null
            ? GetBuilder<AddAppointementController>(
                builder: (addappcontr2) {
                  return InputDecorator(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        isDense: true,
                        hint:  Text("Please choose the appointment kind".tr), // translation
                        value: addappcontr2.selectedkind,
                        items: !Get.find<SessionVariablesController>().isPatient()
                          ?addappcontr2.appointkinds.map((kind) {
                            return DropdownMenuItem(
                              value: kind,
                              child: Text(kind),
                            );
                          }).toList()
                          :addappcontr2.appointementkindsforpatient.map((kind) {
                            return DropdownMenuItem(
                              value: kind,
                              child: Text(kind),
                            );
                          }).toList(),
                        onChanged: (newvalue) {
                          addappcontr2.changetheselectedkind(newvalue);
                        },
                      ),
                    ),
                  );
                },
              )
            : const SizedBox(height: 20),
            const SizedBox(height: 20),
            !Get.find<SessionVariablesController>().isPatient() && patientID == null && appointmnetId == null
            ? CustomTextField.email(
                controller: _emailcontroller,
              )
            : const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

   Widget _buildWebAddAppointment(BuildContext context) {
    final appointmnetId = Get.parameters['appointmentId'];
    final patientID = Get.parameters['patientId'];
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.1,
        vertical: MediaQuery.of(context).size.height * 0.02,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Image(
                height: MediaQuery.of(context).size.height * 0.6,
                image:  AssetImage('images/appionment.png'),
              ),
            ),
          ),
          SizedBox(width: 35),
          Expanded(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 600), // Limit width for web
                child: Form(
                  key: _addAppointemenFormKey,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                      Center(
                        child: Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: appointmnetId == null
                              ?Text(
                                '40'.tr,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              )
                              :Text(
                                'change appointment'.tr,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8, // Adjusted width for web
                          child: CustomTextField.date(
                            controller: _datecontroller,
                          ),
                        ),
                        SizedBox(height: 20),
                        /***************************/
                        (appointmnetId == null && patientID == null) && !Get.find<SessionVariablesController>().isDoctor()
                        ? GetBuilder<AddAppointementController>(
                builder: (addappcontr) {
                  return InputDecorator(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton(
                        hint:  Text("Please choose a department".tr), // translation
                        value: (addappcontr.selecteddepartment=="ophtalmologie")
                          ?'81'.tr
                          :(addappcontr.selecteddepartment=="cardiologie")
                            ?'82'.tr
                            :(addappcontr.selecteddepartment=="gynécologie")
                              ?'83'.tr
                              :'84'.tr,
                        items: addappcontr.departmets.map((dep) {
                          return DropdownMenuItem(
                            value: dep,
                            child: Text(dep),
                          );
                        }).toList(),
                        onChanged: (newvalue) {
                          addappcontr.changetheselected(newvalue);
                        },
                      ),
                    ),
                  );
                },
              )
                        : SizedBox(height: 0),
                        /***************************/
                        SizedBox(height: 20),
                        appointmnetId == null
                        ? GetBuilder<AddAppointementController>(
                            builder: (addappcontr2) {
                              return InputDecorator(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton(
                                    isDense: true,
                                    hint:  Text("Please choose the appointment kind".tr), // translation
                                    value: addappcontr2.selectedkind,
                                    items: !Get.find<SessionVariablesController>().isPatient()
                                          ?addappcontr2.appointkinds.map((kind) {
                                            return DropdownMenuItem(
                                              value: kind,
                                              child: Text(kind),
                                            );
                                          }).toList()
                                          :addappcontr2.appointementkindsforpatient.map((kind) {
                                            return DropdownMenuItem(
                                              value: kind,
                                              child: Text(kind),
                                            );
                                          }).toList(),
                                    onChanged: (newvalue) {
                                      addappcontr2.changetheselectedkind(newvalue);
                                    },
                                  ),
                                ),
                              );
                            },
                          )
                        : SizedBox(height: 20),
                        SizedBox(height: 20),
                        !Get.find<SessionVariablesController>().isPatient() && patientID == null
                        ? SizedBox(
                            width: MediaQuery.of(context).size.width * 0.8, // Adjusted width for web
                            child: CustomTextField.email(
                              controller: _emailcontroller,
                            ),
                          )
                        : SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
