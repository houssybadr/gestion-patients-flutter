import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';

import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/doctor.dart';
import 'package:get/get.dart';

import '../Widgets/appoitment_patient.dart';
import '../controllers/pendding_appointment_controller.dart';
import '../models/patient.dart';

class AppointmentsScreen extends GetView {
  const AppointmentsScreen({super.key});

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                top: 20),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
           
                //Get.toNamed('/addApointementScreen');
              },
              child: Ink(
                height: 130,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.deepPurple.shade100,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "40".tr,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 20),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Icon(
                      Icons.add_circle_outline_rounded,
                      size: 50,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                top: 10,
                bottom: 7),
            child: Title(
                color: Theme.of(context).colorScheme.onBackground,
                child: Text(
                  '41'.tr,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                )),
          ),
          GetBuilder<PenddingAppointmentController>(builder: (controller) {
            return Expanded(
              child: Padding(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02 - 5,
                right: MediaQuery.of(context).size.height * 0.02 - 5,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.transparent,
                  ),
                  child:(Get.find<SessionVariablesController>().isPatient())
                  ?StreamBuilder(
                    stream: controller.getUpcomingAppointements(),
                   
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return  Center(child:CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)); 
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                      QuerySnapshot querySnapshot = snapshot.data as QuerySnapshot;
                      List appointments = querySnapshot.docs;
                      return(appointments.isEmpty)
                        ?Padding(
                          padding: EdgeInsets.only(
                          left: MediaQuery.of(context).size.height * 0.01,
                          right: MediaQuery.of(context).size.height * 0.01,
                          bottom: 20
                          ),
                          child: Container(
                            height: double.maxFinite,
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
                            child: Center(
                              child: Text("68".tr),
                            ),
                          ),
                        )
                        :ListView.builder(
                          itemCount: appointments.length,
                          itemBuilder: (context, index) {
                              Appointment appointment = appointments[index].data() as Appointment;
                              
                              {
                              return StreamBuilder(
                                stream: controller.getDoctorSnapshot(appointment.doctorId),
                                builder: (context, snapshot) {
                                  
                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                      return const SizedBox() ;
                                    } else if (snapshot.hasError) {
                                      return Text('Error: ${snapshot.error}');
                                    } else{
                                      DocumentSnapshot<Doctor> doctorSnapshot = snapshot.data as DocumentSnapshot<Doctor>;
                                      Doctor doctor=doctorSnapshot.data() as Doctor;
                                      return Padding(
                                        padding: EdgeInsets.only(
                                            top: 10,
                                            left: 5,
                                            right: 5,
                                            bottom: (appointments.length-1==index)
                                                ? 10
                                                : 0),
                                        child: PatientAppointement.patient(

                                          documentId: appointments[index].id as String, 
                                          appointment: appointment, 
                                          doctor: doctor,
                                        ),
                                      );
                                  }
                                }
                              );
                            }
                        },
                      );
                    }
                    }
                  )
                  :(Get.find<SessionVariablesController>().isDoctor())
                    ? StreamBuilder(
                      stream: controller.getTodaysAppointementsDoctorVersion(), 
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary));
                        } else if (snapshot.hasError) {
                          return Text('Error: ${snapshot.error}');
                        } else {
                          QuerySnapshot<Map<String, dynamic>> querySnapshot = snapshot.data! as QuerySnapshot<Map<String, dynamic>>;
                          List<DocumentSnapshot<Map<String, dynamic>>> appointments = querySnapshot.docs;
                          print(appointments);
                          return (appointments.isEmpty)
                            ? Padding(
                                padding: EdgeInsets.only(left: MediaQuery.of(context).size.height * 0.01, right: MediaQuery.of(context).size.height * 0.01, bottom: 20),
                                child: Container(
                                  height: double.maxFinite,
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
                                  child: Center(
                                    child: Text("68".tr), // Correction de cette partie
                                  ),
                                ),
                              )
                            : ListView.builder(
                                itemCount: appointments.length,
                                itemBuilder: (context, index) {
                                  Appointment appointment = Appointment.fromJson(appointments[index].data()!);
                                  return StreamBuilder(
                                    stream: controller.findPatientByAppoitment(appointments[index].id), 
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState == ConnectionState.waiting) {
                                        return const SizedBox();
                                      } else if (snapshot.hasError) {
                                        printError(info: "${snapshot.error}" );
                                        return Text('Error: ${snapshot.error}');
                                      } else {
                                        DocumentSnapshot<Object?>? documentSnapshot = snapshot.data ;
                                        Patient? patient =Patient.fromJson(documentSnapshot!.data() as Map<String, dynamic>) ;
                                        printError(info:documentSnapshot.id);
                                        return Padding(
                                          padding: EdgeInsets.only(
                                            top: 10,
                                            left: 5,
                                            right: 5,
                                            bottom: (appointments.length - 1 == index) ? 10 : 0,
                                          ),
                                          child: PatientAppointement.doctor(
                                            documentId: appointments[index].id, 
                                            appointment: appointment, 
                                            patient: patient, 
                                            patientId: documentSnapshot.id,
                                          ),
                                        );
                                      }
                                    }
                                  );
                                },
                              );
                          }
                        },
                    )

                        :Container(child: Text("Who are u"),)
                ),
              ),
            ));
          }),
        ],
      ),
    );
  }

  
}
