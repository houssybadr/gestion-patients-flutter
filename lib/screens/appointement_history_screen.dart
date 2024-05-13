

import 'dart:io';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/report.dart';
import 'package:gestion_patients_flutter/dao/pdf_generation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:gestion_patients_flutter/controllers/add_report_screen_controller.dart';
import 'package:gestion_patients_flutter/controllers/pendding_appointment_controller.dart';
import 'package:universal_html/html.dart' show AnchorElement;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:convert';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';

import '../Widgets/appointment_cont.dart';
import '../Widgets/circular_statistiques.dart';

import '../models/doctor.dart';


class AppointementsHistoryScreen extends GetView {
  const AppointementsHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            // For mobile layout
            return buildMobileView(context);
          } else {
            // For web layout
            return buildWebView(context);
          }
        },
      ),
    );
  }

  Widget buildMobileView(BuildContext context) {
    // Your existing mobile UI code
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            backgroundColor: Theme.of(context).colorScheme.background,
            pinned: true,
            floating: false,
            expandedHeight: (MediaQuery.of(context).size.width /
                        MediaQuery.of(context).size.height) <
                    1.63
                ? (MediaQuery.of(context).size.width * 0.19 * 2.1) + 80
                : (MediaQuery.of(context).size.width * 0.09 * 2.1) + 80,
            flexibleSpace: FlexibleSpaceBar(
              title: ((Get.parameters['historyType']) == 'attended')
                  ? Text(
                      "38".tr,
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Colors.deepPurple.shade200),
                    )
                  : Text(
                      "39".tr,
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Colors.red.shade200),
                    ),
              background: ((Get.parameters['historyType']) == 'attended')
                  ? Hero(
                      tag: 'atended-appoitements',
                      child: GestureDetector(
                        child: CircularStatistique.normal(
                          percent: double.parse(Get.parameters['percent']!),
                        ),
                      ),
                    )
                  : Hero(
                      tag: 'canceled-appoitement',
                      child: CircularStatistique.red(percent: double.parse(Get.parameters['percent']!)),
                    ),
            ),
          ),
          GetBuilder<PenddingAppointmentController>(
            builder: (controller) {
              return StreamBuilder(
                stream: (Get.parameters['historyType']=='attended')
                  ? controller.getAttendedAppointementsPatientVersion()
                  : controller.getCancelldAppointementsPatientVersion(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    printError(info:"If snapshot has no data");
                    return SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)),
                    );
                  } else if (snapshot.hasError) {
                    printError(info:"If there's an error with the snapshot");
                    return SliverFillRemaining(
                      child: Center(child: Text('Error: ${snapshot.error}')),
                    );
                  } else if (!snapshot.hasData) {
                   printError(info:"If snapshot has no data");
                    return const SliverFillRemaining(
                      child: Center(child: Text("No data available")),
                    );
                  }

                  QuerySnapshot querySnapshot = snapshot.data as QuerySnapshot;
                  List<DocumentSnapshot> appointments = querySnapshot.docs;

                  return SliverPadding(
                    padding: EdgeInsets.only(
                      top: 10,
                      left: MediaQuery.of(context).size.height * 0.02,
                      right: MediaQuery.of(context).size.height * 0.02,
                      bottom: 10
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (BuildContext context, int index) {
                          Appointment appointment = appointments[index].data() as Appointment;
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: 10
                            ),
                            child: StreamBuilder(
                              stream: controller.getDoctorSnapshot(appointment.doctorId),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState == ConnectionState.waiting) {
                                  return const SizedBox.shrink();
                                } else if (snapshot.hasError) {
                                  return Text('Error: ${snapshot.error}');
                                } else if (!snapshot.hasData) {
                                  return const Text('No doctor data available');
                                }
                              
                                DocumentSnapshot<Doctor> doctorSnapshot = snapshot.data as DocumentSnapshot<Doctor>;
                                Doctor doctor = doctorSnapshot.data()!;
                                return InkWell(
                                  radius: 20,
                                 onTap: () async {
                                  if((Get.parameters['historyType']) == 'attended'){
                                    // Show a loading dialog
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Center(
                                          child: CircularProgressIndicator(
                                            color: Theme.of(context).colorScheme.secondary,
                                          ),
                                        );
                                      },
                                      barrierDismissible: false,
                                    );

                                    PdfGenerator pdfGenerator=PdfGenerator();
                                    Report report = (await Get.find<AddReportScreenControler>().getReport(appointments[index].id))!;
                                    if (Get.parameters['historyType'] == 'attended') {
                                      
                                       
                                      if (kIsWeb) {
                                        
                                        List<int> bytes= await pdfGenerator.pdfToBytes(
                                          appointment: appointment,
                                          report: report,
                                          doctorName: '${doctor.fname} ${doctor.lname}',
                                        );
                                        AnchorElement(
                                        href:
                                            'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}'
                                        )..setAttribute('download', 'rapport.pdf')..click();
                                      } else {
                                        String filePath = await pdfGenerator.generateReportPdf(
                                          appointment: appointment,
                                          report: report,
                                          doctorName: '${doctor.fname} ${doctor.lname}',
                                        );
                                        OpenFile.open(filePath);
                                      }
                                  }

                                  // Close the dialog
                                  Navigator.pop(context);
                                }
                                },

                                  child: Ink(
                                    
                                    child: AppointmentCont(
                                      title: controller.filtreToString(appointment.filtre),
                                      date: appointment.date.toDate(),
                                      docName: "${doctor.fname} ${doctor.lname}",
                                      image: controller.filtreToImage(appointment.filtre),
                                    ),
                                  ),
                                );
                              }
                            ),
                          );
                        }, 
                        childCount: appointments.length,
                      ),
                    ),
                  );
                }
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildWebView(BuildContext context) {
   return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            backgroundColor: Theme.of(context).colorScheme.background,
            pinned: true,
            floating: false,
            expandedHeight: (MediaQuery.of(context).size.width /
                        MediaQuery.of(context).size.height) <
                    1.63
                ? (MediaQuery.of(context).size.width * 0.19 * 2.1) + 80
                : (MediaQuery.of(context).size.width * 0.09 * 2.1) + 80,
            flexibleSpace: FlexibleSpaceBar(
              title: ((Get.parameters['historyType']) == 'attended')
                  ? Text(
                      "38".tr,
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Colors.deepPurple.shade200),
                    )
                  : Text(
                      "39".tr,
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Colors.red.shade200),
                    ),
              background: ((Get.parameters['historyType']) == 'attended')
                  ? Hero(
                      tag: 'atended-appoitements',
                      child: GestureDetector(
                        child: CircularStatistique.normal(
                          percent: double.parse(Get.parameters['percent']!),
                        ),
                      ),
                    )
                  : Hero(
                      tag: 'canceled-appoitement',
                      child: CircularStatistique.red(percent: double.parse(Get.parameters['percent']!)),
                    ),
            ),
          ),
          GetBuilder<PenddingAppointmentController>(
            builder: (controller) {
              return StreamBuilder(
                stream: (Get.parameters['historyType']=='attended')
                  ? controller.getAttendedAppointementsPatientVersion()
                  : controller.getCancelldAppointementsPatientVersion(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    printError(info:"If snapshot has no data");
                    return SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)),
                    );
                  } else if (snapshot.hasError) {
                    printError(info:"If there's an error with the snapshot");
                    return SliverFillRemaining(
                      child: Center(child: Text('Error: ${snapshot.error}')),
                    );
                  } else if (!snapshot.hasData) {
                   printError(info:"If snapshot has no data");
                    return const SliverFillRemaining(
                      child: Center(child: Text("No data available")),
                    );
                  }

                  QuerySnapshot querySnapshot = snapshot.data as QuerySnapshot;
                  List<DocumentSnapshot> appointments = querySnapshot.docs;

                  return SliverPadding(
                    padding: EdgeInsets.only(
                      top: 20,
                      left: MediaQuery.of(context).size.height * 0.40,
                      right: MediaQuery.of(context).size.height * 0.40,
                      bottom: 20
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (BuildContext context, int index) {
                          Appointment appointment = appointments[index].data() as Appointment;
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: 10
                            ),
                            child: StreamBuilder(
                              stream: controller.getDoctorSnapshot(appointment.doctorId),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState == ConnectionState.waiting) {
                                  return const SizedBox.shrink();
                                } else if (snapshot.hasError) {
                                  return Text('Error: ${snapshot.error}');
                                } else if (!snapshot.hasData) {
                                  return const Text('No doctor data available');
                                }
                              
                                DocumentSnapshot<Doctor> doctorSnapshot = snapshot.data as DocumentSnapshot<Doctor>;
                                Doctor doctor = doctorSnapshot.data()!;
                                return InkWell(
                                  radius: 20,
                                 onTap: () async {
                                  if((Get.parameters['historyType']) == 'attended'){
                                    // Show a loading dialog
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return Center(
                                          child: CircularProgressIndicator(
                                            color: Theme.of(context).colorScheme.secondary,
                                          ),
                                        );
                                      },
                                      barrierDismissible: false,
                                    );

                                    
                                    PdfGenerator pdfGenerator=PdfGenerator();
                                    Report report = (await Get.find<AddReportScreenControler>().getReport(appointments[index].id))!;
                                    
                                       
                                      if (kIsWeb) {
                                        
                                        List<int> bytes= await pdfGenerator.pdfToBytes(
                                          appointment: appointment,
                                          report: report,
                                          doctorName: '${doctor.fname} ${doctor.lname}',
                                        );
                                        AnchorElement(
                                        href:
                                            'data:application/octet-stream;charset=utf-16le;base64,${base64.encode(bytes)}'
                                        )
                                        ..setAttribute('download', 'rapport.pdf')
                                        ..click();
                                      } else {
                                        if (Get.parameters['historyType'] == 'attended') {
                                          String filePath = await pdfGenerator.generateReportPdf(
                                          appointment: appointment,
                                          report: report,
                                          doctorName: '${doctor.fname} ${doctor.lname}',
                                        );
                                        OpenFile.open(filePath);
                                      }
                                  }


                                  // Close the dialog
                                  Navigator.pop(context);
                                }
                                },

                                  child: Ink(
                                    
                                    child: AppointmentCont(
                                      title: controller.filtreToString(appointment.filtre),
                                      date: appointment.date.toDate(),
                                      docName: "${doctor.fname} ${doctor.lname}",
                                      image: controller.filtreToImage(appointment.filtre),
                                    ),
                                  ),
                                );
                              }
                            ),
                          );
                        }, 
                        childCount: appointments.length,
                      ),
                    ),
                  );
                }
              );
            },
          ),
        ],
      ),
    );
}
}

Future<void> launchInBrowser(String url) async {
  if (await canLaunch(url)) {
    await launch(url, forceSafariVC: false, forceWebView: false);
  } else {
    throw 'Could not launch $url';
  }
}