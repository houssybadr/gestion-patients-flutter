import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/pendding_appointment_controller.dart';
import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/models/enums/state.dart'; // import the enum file

class PatientAppointement extends StatelessWidget {
  final String title;
  final DateTime date;
  final String docName;
  final String image;
  final String documentId;
  final Appointment appointment;

  const PatientAppointement({
    required this.title,
    required this.date,
    required this.docName,
    required this.image,
    required this.documentId,
    required this.appointment,
    Key? key, 
  }) : super(key: key);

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
                    backgroundImage: AssetImage(image),
                    radius: 25,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    title,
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
                        Text(
                          "${"30".tr} :",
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
                        Text(docName),
                        const SizedBox(height: 7),
                        Text(formatDate()),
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
              PopupMenuButton<String>(
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15), // Customize the radius here
                ),
                padding: EdgeInsets.zero,
                itemBuilder: (BuildContext context) => [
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
                onSelected: (String value) {
                  switch (value) {
                    case 'Annuler':
                        Get.find<PenddingAppointmentController>().updateAppoitment(
                          documentId: documentId, 
                          appointement: appointment.copyWith(state: appointmentState.cancelled), 
                        );
                      break;
                    case 'Modifier':
                      break;
                    case 'ajouterRapport':
                      Get.toNamed('/addReportScreen');
                  }
                },
              ),
              Expanded(child: Container()),
              GestureDetector(
                child: Row(
                  children: [
                    Text('36'.tr),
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

  String formatDate() {
    return "${date.year}-${date.month < 10 ? "0${date.month}" : '${date.month}'}-${date.day < 10 ? "0${date.day}" : '${date.day}'}";
  }
}

