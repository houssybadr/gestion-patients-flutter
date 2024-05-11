import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/text_Field.dart';
import 'package:gestion_patients_flutter/controllers/add_staff_controller.dart';
import 'package:get/get.dart';

final _addStaffFormKey = GlobalKey<FormState>();

// ignore: must_be_immutable
class AddStaffScreen extends GetView {
  final TextEditingController textEditingController=TextEditingController();

   AddStaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Theme.of(context).colorScheme.primary,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_addStaffFormKey .currentState!.validate()) {
            Get.back();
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
    return Form(
      key: _addStaffFormKey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Title(
              color: Theme.of(context).colorScheme.onBackground,
              child: const Text(
                'Add employe', //translation
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField.prenom(
              controller: textEditingController,
            ),
            const SizedBox(height: 20),
            CustomTextField.nom(
              controller: textEditingController,
            ),
            const SizedBox(height: 20),
            CustomTextField.cin(
              controller: textEditingController,
            ),
            const SizedBox(height: 20),
            CustomTextField.email(
              controller: textEditingController,
            ),
            const SizedBox(height: 20),
            /*CustomTextField.password(
              controller: textEditingController,
            ),*/
            const SizedBox(height: 20),
            CustomTextField.phone(
              controller: textEditingController,
            ),
            const SizedBox(height: 20),
            /***************************/
            /*GetBuilder<AddStaffController>(
              builder: (addappcontr) {
                return InputDecorator(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton(
                      hint:  Text("Please choose a department".tr), // translation
                      value: addappcontr.selecteddepartment,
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
            ),
            const SizedBox(height: 20),
            GetBuilder<AddStaffController>(
              builder: (controller) {
                return Row(
                  children: [
                    RadioListTile(
                      value: false,
                      title: const Text("doctor"), //translate
                      groupValue: controller.isDoctorSelected,
                      onChanged: (value) {
                        controller.selectDoctor();
                      },
                    ),
                    RadioListTile(
                      title: const Text("nurse"),
                      value: true,
                      groupValue: controller.isNurseSelected,
                      onChanged: (value) {
                        controller.selectNurse();
                      },
                    )
                  ],
                );
              }
            ),*/
          ],
        ),
      ),
    );
  }

   Widget _buildWebAddAppointment(BuildContext context) {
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
                  key: _addStaffFormKey,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                      Center(
                        child: Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: const Text(
                              'add employe', //translation
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ), 
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: CustomTextField.prenom(
                            controller: controller,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: CustomTextField.nom(
                            controller: controller,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: CustomTextField.cin(
                            controller: controller,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: CustomTextField.email(
                            controller: controller,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: CustomTextField.password(
                            controller: controller,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: CustomTextField.phone(
                            controller: controller,
                          ),
                        ),
                        const SizedBox(height: 20),
                        /***************************/
                        GetBuilder<AddStaffController>(
                          builder: (addappcontr) {
                            return InputDecorator(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(5.0)),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton(
                                  hint:    Text("Please choose a department".tr), // translation
                                  value: addappcontr.selecteddepartment,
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
                        ),
                        /***************************/
                        const SizedBox(height: 20),
                        GetBuilder<AddStaffController>(
                          builder: (controller) {
                            return Row(
                              children: [
                                RadioListTile(
                                  value: false,
                                  title: const Text("doctor"), //translate
                                  groupValue: controller.isDoctorSelected,
                                  onChanged: (value) {
                                    controller.selectDoctor();
                                  },
                                ),
                                RadioListTile(
                                  title: const Text("nurse"),
                                  value: true,
                                  groupValue: controller.isNurseSelected,
                                  onChanged: (value) {
                                    controller.selectNurse();
                                  },
                                )
                              ],
                            );
                          }
                        ),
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
