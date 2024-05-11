import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/pendding_appointment_controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/doctor.dart';
import 'package:gestion_patients_flutter/models/patient.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/models/enums/state.dart'; 

// ignore: must_be_immutable
class PatientAppointement extends StatelessWidget {
  final Appointment appointment;
  late Patient? patient; 
  late Doctor? doctor; 
  final String documentId;
  late String? patientId;

  PatientAppointement.patient({
    required this.documentId,
    required this.appointment,
    required this.doctor,
    Key? key, 
  }) : super(key: key){
    patient=null;
  }
  
  PatientAppointement.doctor({
    required this.documentId,
    required this.appointment,
   
    required this.patient,  
    required this.patientId,
    Key? key, 
  }) : super(key: key){
    doctor=null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(Get.find<PenddingAppointmentController>().filtreToImage(appointment.filtre),),
                    radius: 25,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    Get.find<PenddingAppointmentController>().filtreToString(appointment.filtre),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if(Get.find<SessionVariablesController>().isPatient())
                        Text(
                          "${"30".tr} :",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if(!Get.find<SessionVariablesController>().isPatient())
                        Text(
                          "${"31".tr} :",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          "${"37".tr} :",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if(Get.find<SessionVariablesController>().isPatient())
                        Text("${doctor!.fname} ${doctor!.lname}"),
                        if(!Get.find<SessionVariablesController>().isPatient())
                        Text("${patient!.fname} ${patient!.lname}"),
                        const SizedBox(height: 7),
                        
                        Text("${appointment.date.toDate().year}-${appointment.date.toDate().month}-${appointment.date.toDate().day}"),
                        
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if(Get.currentRoute!="/AppointementsHistoryScreen")
              PopupMenuButton<String>(
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15), // Customize the radius here
                ),
                padding: EdgeInsets.zero,
                itemBuilder: (BuildContext context) => [
                  if(!Get.find<SessionVariablesController>().isDoctor())
                  PopupMenuItem(
                    value: 'Modifier',
                    child: Row(
                      children: [
                        Text("33".tr),
                        Expanded(child: Container()),
                        const Icon(Icons.edit),
                      ],
                    ),
                  ),
                  if(!Get.find<SessionVariablesController>().isDoctor())
                  PopupMenuItem(
                    value: "Annuler",
                    child: Row(
                      children: [
                        Text(
                          "32".tr,
                          style: const TextStyle(color: Colors.red),
                        ),
                        Expanded(child: Container()),
                        const Icon(
                          Icons.delete_rounded,
                          color: Colors.red,
                        ),
                      ],
                    ),
                  ),
                  if(Get.find<SessionVariablesController>().isDoctor() || Get.find<SessionVariablesController>().isNurse())
                  PopupMenuItem(
                      value: "ajouterRapport",
                      child: Row(
                        children: [
                          Text("47".tr),
                          Expanded(child: Container()),
                          const Icon(Icons.add_circle_sharp),
                        ],
                      ))
                ],
                onSelected: (String value) async {
                  switch (value) {
                    case 'Annuler':
                        if(Get.find<SessionVariablesController>().isPatient()){
                          Get.find<PenddingAppointmentController>().updateAppoitment(
                            documentId: documentId, 
                            appointement: appointment.copyWith(state: appointmentState.cancelled), 
                          );
                        }
                        if(Get.find<SessionVariablesController>().isNurse()){
                          final patientId = await Get.find<PenddingAppointmentController>().findPatientIDByAppoitment(documentId);
                          Get.find<PenddingAppointmentController>().updateAppoitmentnurse(
                            patientId: patientId,
                            documentId: documentId, 
                            appointement: appointment.copyWith(state: appointmentState.cancelled), 
                          );
                        }
                      break;
                    case 'Modifier':
                      Get.toNamed("addApointementScreen?appointmentId=$documentId");

                      break;
                    case 'ajouterRapport':
                      Get.toNamed('/addReportScreen?appointment=$documentId&patientId=$patientId');
                  }
                },
              ),
              Expanded(child: Container()),
              if(Get.currentRoute=="/AppointementsHistoryScreen")
              GestureDetector(
                child: Row(
                  children: [
                    Text('70'.tr),
                    const Icon(Icons.navigate_next_rounded)
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

 
}

