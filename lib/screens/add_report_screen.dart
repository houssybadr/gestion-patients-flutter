import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/custom_text_area.dart';
import 'package:gestion_patients_flutter/controllers/add_report_screen_controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:get/get.dart';

final _addRepportScreenFormKey = GlobalKey<FormState>();

// ignore: must_be_immutable
class AddReportScreen extends GetView {
  late TextEditingController _reasonForConsultation;
  late TextEditingController _testsConducted;
  late TextEditingController _diagnosis;
  late TextEditingController _prescribedTreatment;

  AddReportScreen({Key? key}) {
    _reasonForConsultation = TextEditingController();
    _testsConducted = TextEditingController();
    _diagnosis = TextEditingController();
    _prescribedTreatment = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          // Mobile layout
          return _buildMobileLayout(context);
        } else {
          // Web layout
          return _buildWebLayout(context);
        }
      },
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Form(
      key: _addRepportScreenFormKey,
      child: Scaffold(
          appBar: AppBar(),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () async{
                      printError(info: 'userId:${Get.find<SessionVariablesController>().userId}');
                      printError(info: 'appontmentId:${Get.parameters['appointment']!}');
                      printError(info: 'patientId:${Get.parameters['patientId']!}');
                      if (_addRepportScreenFormKey.currentState!.validate()) {
                        await Get.find<AddReportScreenControler>().addReport(
                          patientId: Get.parameters['patientId']!, 
                          appointementId: Get.parameters['appointment'] as String,
                          reasonForConsultation: _reasonForConsultation.text,
                          testsConducted: _testsConducted.text, 
                          diagnosis: _diagnosis.text, 
                          prescribedTreatment: _prescribedTreatment.text,
                          context: context,
                          gotonamed: true
                        );
                        // Get.toNamed("/addApointementScreen?patientId=${Get.parameters['patientId']!}");
                      }
                     
                      
                      
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(
                          (MediaQuery.of(context).size.width / 3) * 2 + 20, 55),
                      backgroundColor: Theme.of(context).colorScheme.secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "48".tr,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                  ),
                ),
                Flexible(
                  flex: 1,
                  child: ElevatedButton(
                      onPressed: () async{
                        
                        if (_addRepportScreenFormKey.currentState!.validate()) {
                          Get.find<AddReportScreenControler>().addReport(
                            patientId: Get.parameters['patientId'] as String, 
                            appointementId: Get.parameters['appointment'] as String,
                            reasonForConsultation: _reasonForConsultation.text,
                            testsConducted: _testsConducted.text, 
                            diagnosis: _diagnosis.text, 
                            prescribedTreatment: _prescribedTreatment.text,
                            context: context,
                            gotonamed: false
                          );
                        }
                       
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(60, 55),
                        backgroundColor: Colors.deepPurple.shade200,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Icon(
                        Icons.save_rounded,
                        color: Colors.white,
                      )),
                ),
              ],
            ),
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 0),
              child: ListView(
                scrollDirection: Axis.vertical,
                children: [
                  Title(
                      color: Theme.of(context).colorScheme.onBackground,
                      child: Text(
                        '47'.tr,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      )),
                  const SizedBox(
                    height: 20,
                  ),
                  //Motif De Consultation
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 0,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.grey,
                          size: 17,
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "49".tr,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.deepPurple),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  CustomTextArea(
                    icon: const Icon(Icons.history),
                    hint: '50'.tr,
                    minimumLines: 2,
                    maximumLines: 4,
                    controller: _reasonForConsultation,
                  ),
                  const SizedBox(height: 20),
                  //Examen realisé
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 0,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.grey,
                          size: 17,
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "51".tr,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.deepPurple),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  CustomTextArea(
                    icon: const Icon(
                      Icons.youtube_searched_for_rounded,
                    ),
                    hint: '52'.tr,
                    minimumLines: 3,
                    maximumLines: 4,
                    controller: _testsConducted,
                  ),
                  const SizedBox(height: 20),
                  //Diagnostic
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 0,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.grey,
                          size: 17,
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "53".tr,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.deepPurple),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  CustomTextArea(
                    icon: const Icon(
                      Icons.medical_information_rounded,
                    ),
                    hint: '54'.tr,
                    minimumLines: 3,
                    maximumLines: 4,
                    controller: _diagnosis,
                  ),
                  const SizedBox(height: 20),
                  //Diagnostic
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 0,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.grey,
                          size: 17,
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "55".tr,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.deepPurple),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  CustomTextArea(
                    icon: const Icon(
                      Icons.local_pharmacy_rounded,
                    ),
                    hint: '56'.tr,
                    minimumLines: 2,
                    maximumLines: 4,
                    controller: _prescribedTreatment,
                  ),
                ],
              ),
            ),
          )),
    );
  }

 Widget _buildWebLayout(BuildContext context) {
  return Form(
    key: _addRepportScreenFormKey,
    child: Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.height * 0.02,
          vertical: 20,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child:Image(
                height: MediaQuery.of(context).size.height * 0.6,
                image:  AssetImage('images/report.png'),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: ListView(
                  scrollDirection: Axis.vertical,
                  children: [
              Center(
                 child:Title(
                      color: Theme.of(context).colorScheme.onBackground,
                      child: Text(
                        '47'.tr,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                     ),
                    const SizedBox(
                      height: 20,
                    ),
                    //Motif De Consultation
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.grey,
                            size: 17,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "49".tr,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 7,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CustomTextArea(
                        icon: const Icon(Icons.history),
                        hint: '50'.tr,
                        minimumLines: 2,
                        maximumLines: 4,
                        controller: _reasonForConsultation,
                      ),
                    ),
                    const SizedBox(height: 20),
                    //Examen realisé
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.grey,
                            size: 17,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "51".tr,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 7,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CustomTextArea(
                        icon: const Icon(
                          Icons.youtube_searched_for_rounded,
                        ),
                        hint: '52'.tr,
                        minimumLines: 3,
                        maximumLines: 4,
                        controller: _testsConducted,
                      ),
                    ),
                    const SizedBox(height: 20),
                    //Diagnostic
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.grey,
                            size: 17,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "53".tr,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 7,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CustomTextArea(
                        icon: const Icon(
                          Icons.medical_information_rounded,
                        ),
                        hint: '54'.tr,
                        minimumLines: 3,
                        maximumLines: 4,
                        controller: _diagnosis,
                      ),
                    ),
                    const SizedBox(height: 20),
                    //Diagnostic
                    Padding(
                      padding: const EdgeInsets.only(left: 0),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color: Colors.grey,
                            size: 17,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "55".tr,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 7,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CustomTextArea(
                        icon: const Icon(
                          Icons.local_pharmacy_rounded,
                        ),
                        hint: '56'.tr,
                        minimumLines: 2,
                        maximumLines: 4,
                        controller: _prescribedTreatment,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Padding(
  padding: const EdgeInsets.symmetric(horizontal: 39),
  child:Center(
  child: Row(
    mainAxisAlignment: MainAxisAlignment.center, // Align buttons in the center of the row
    children: [
      ElevatedButton(
        onPressed: () async {
          if (_addRepportScreenFormKey.currentState!.validate()) {
            await Get.find<AddReportScreenControler>().addReport(
              patientId: Get.parameters['patientId']!,
              appointementId: Get.parameters['appointment'] as String,
              reasonForConsultation: _reasonForConsultation.text,
              testsConducted: _testsConducted.text,
              diagnosis: _diagnosis.text,
              prescribedTreatment: _prescribedTreatment.text,
              context: context,
              gotonamed: true
            );
          }
        },
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(160, 55), // Fixed width for the first button
          backgroundColor: Theme.of(context).colorScheme.secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          "48".tr,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      SizedBox(width: 50), // Space between buttons
      ElevatedButton(
        onPressed: () async {
          if (_addRepportScreenFormKey.currentState!.validate()) {
            Get.find<AddReportScreenControler>().addReport(
              patientId: Get.parameters['patientId'] as String,
              appointementId: Get.parameters['appointment'] as String,
              reasonForConsultation: _reasonForConsultation.text,
              testsConducted: _testsConducted.text,
              diagnosis: _diagnosis.text,
              prescribedTreatment: _prescribedTreatment.text,
              context: context,
              gotonamed: false
            );
          }
        },
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(60, 55), // Flexible width for the second button
          backgroundColor: Colors.deepPurple.shade200,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Icon(
          Icons.save_rounded,
          color: Colors.white,
        ),
      ),
    ],
  ),
),
),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
}
