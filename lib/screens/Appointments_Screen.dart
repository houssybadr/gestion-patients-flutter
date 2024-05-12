import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';

import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/doctor.dart';
import 'package:get/get.dart';

import '../Widgets/appoitment_patient.dart';
import '../controllers/pendding_appointment_controller.dart';
import '../models/patient.dart';
class AppointmentsScreen extends GetView {
  const AppointmentsScreen({Key? key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 600) {
            // For Web Layout
            return _buildWebLayout(context);
          } else {
            // For Mobile Layout
            return _buildMobileLayout(context);
          }
        },
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    // Keep the original mobile layout as it is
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
           
                Get.toNamed('/addApointementScreen');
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
              bottom: 7
            ),
            child: Title(
              color: Theme.of(context).colorScheme.onBackground,
              child: Text(
                ((Get.find<SessionVariablesController>().isPatient())||(Get.find<SessionVariablesController>().isNurse()))
                ?'41'.tr
                :"69".tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              )
            ),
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
                  child:(Get.find<SessionVariablesController>().isNurse())
                  ? FutureBuilder(
                    future: controller.getUpcommingAppointmentsNurseVersion(), 
                    builder: (context,snapshot){
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)); 
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      }
                      else if(snapshot.data!.docs.isEmpty){
                        return Center(child: Padding(
                          padding: const EdgeInsets.only(top:30.0),
                          child: Text("68".tr),
                        ),);
                      }
                      List<QueryDocumentSnapshot> appointments=snapshot.data!.docs;
                      
                      return ListView.builder(
                        itemCount: appointments.length,
                        itemBuilder: (BuildContext context, int index) {
                          return StreamBuilder(
                            stream: Get.find<PenddingAppointmentController>().findPatientByAppoitment(appointments[index].id,),
                            builder: (context,snapshot){
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return const SizedBox() ;
                              } else if (snapshot.hasError) {
                                return Text('Error: ${snapshot.error}');
                              }
                              DocumentSnapshot<Object?>? patientDocumentSnapshot = snapshot.data ;
                              Patient? patient =Patient.fromJson(patientDocumentSnapshot!.data() as Map<String, dynamic>) ;
                              return Padding(
                                 padding: EdgeInsets.only(
                                  top: 10,
                                  left: 5,
                                  right: 5,
                                  bottom: (appointments.length-1==index)
                                      ? 10
                                      : 0),
                                child: PatientAppointement.doctor(
                                  documentId: appointments[index].id, 
                                  appointment: Appointment.fromJson(appointments[index].data() as Map<String,dynamic>), 
                                  patient: patient, 
                                  patientId: patientDocumentSnapshot.id,
                                ),
                              );
                            }
                          );
                        }, 
                      );
                    }
                  )
                  :StreamBuilder(
                    stream:(Get.find<SessionVariablesController>().isPatient()) 
                    ?controller.getUpcomingAppointements()
                    :controller.getTodaysAppointementsDoctorVersion(), 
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
                            top: 5,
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
                            
                              Appointment appointment =((Get.find<SessionVariablesController>().isPatient()))
                              ?appointments[index].data() as Appointment
                              :Appointment.fromJson(appointments[index].data()!);
                              
                              {
                              return AnimatedContainer(
                                duration: Duration(seconds: 1),
                                child: StreamBuilder(
                                  stream: (Get.find<SessionVariablesController>().isPatient())
                                  ?controller.getDoctorSnapshot(appointment.doctorId)
                                  :controller.findPatientByAppoitment(appointments[index].id), 
                                  builder: (context, snapshot) {
                                    
                                      if (snapshot.connectionState == ConnectionState.waiting) {
                                        return const SizedBox() ;
                                      } else if (snapshot.hasError) {
                                        return Text('Error: ${snapshot.error}');
                                      } else{
                                        if(Get.find<SessionVariablesController>().isPatient()){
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
                                        }else{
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
                                  }
                                ),
                              );
                            }
                        },
                      );
                    }
                    }
                  )
                  
                ),
              ),
            ));
          }),
        ],
      ),
    );
  }

  Widget _buildWebLayout(BuildContext context) {
  return Scaffold(
    body: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // First Column
        Expanded(
          flex: 1,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
                Get.toNamed('/addApointementScreen');
              },
              child: Ink(
                // height: 130,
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
                    Icon(
                      Icons.add_circle_outline_rounded,
                      size: 50,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "40".tr,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Second Column
        Expanded(
          flex: 2,
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Title(
                    color: Theme.of(context).colorScheme.onBackground,
                    child: Text(
                      ((Get.find<SessionVariablesController>().isPatient()) ||
                              (Get.find<SessionVariablesController>().isNurse()))
                          ? '41'.tr
                          : "69".tr,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GetBuilder<PenddingAppointmentController>(
                    builder: (controller) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.transparent,
                          ),
                          child: (Get.find<SessionVariablesController>().isNurse())
                              ? FutureBuilder(
                                  future: controller.getUpcommingAppointmentsNurseVersion(),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                      return Center(
                                        child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary),
                                      );
                                    } else if (snapshot.hasError) {
                                      return Text('Error: ${snapshot.error}');
                                    } else if (snapshot.data!.docs.isEmpty) {
                                      return Center(
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 30.0),
                                          child: Text("68".tr),
                                        ),
                                      );
                                    }
                                    List<QueryDocumentSnapshot> appointments = snapshot.data!.docs;

                                    return ListView.builder(
                                      itemCount: appointments.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        return StreamBuilder(
                                          stream: Get.find<PenddingAppointmentController>()
                                              .findPatientByAppoitment(appointments[index].id),
                                          builder: (context, snapshot) {
                                            if (snapshot.connectionState == ConnectionState.waiting) {
                                              return const SizedBox();
                                            } else if (snapshot.hasError) {
                                              return Text('Error: ${snapshot.error}');
                                            }
                                            DocumentSnapshot<Object?>? patientDocumentSnapshot = snapshot.data;
                                            Patient? patient = Patient.fromJson(patientDocumentSnapshot!.data() as Map<String, dynamic>);
                                            return Padding(
                                              padding: EdgeInsets.only(
                                                top: 10,
                                                left: 5,
                                                right: 5,
                                                bottom: (appointments.length - 1 == index) ? 10 : 0,
                                              ),
                                              child: PatientAppointement.doctor(
                                                documentId: appointments[index].id,
                                                appointment: Appointment.fromJson(appointments[index].data() as Map<String, dynamic>),
                                                patient: patient,
                                                patientId: patientDocumentSnapshot.id,
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    );
                                  },
                                )
                              : StreamBuilder(
                                  stream: (Get.find<SessionVariablesController>().isPatient())
                                      ? controller.getUpcomingAppointements()
                                      : controller.getTodaysAppointementsDoctorVersion(),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                      return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary));
                                    } else if (snapshot.hasError) {
                                      return Text('Error: ${snapshot.error}');
                                    } else {
                                      QuerySnapshot querySnapshot = snapshot.data as QuerySnapshot;
                                      List appointments = querySnapshot.docs;
                                      return (appointments.isEmpty)
                                          ? Padding(
                                              padding: EdgeInsets.only(
                                                top: 5,
                                                left: MediaQuery.of(context).size.height * 0.01,
                                                right: MediaQuery.of(context).size.height * 0.01,
                                                bottom: 20,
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
                                          : ListView.builder(
                                              itemCount: appointments.length,
                                              itemBuilder: (context, index) {
                                                Appointment appointment = ((Get.find<SessionVariablesController>().isPatient()))
                                                    ? appointments[index].data() as Appointment
                                                    : Appointment.fromJson(appointments[index].data()!);
                                                {
                                                  return AnimatedContainer(
                                                    duration: Duration(seconds: 1),
                                                    child: StreamBuilder(
                                                      stream: (Get.find<SessionVariablesController>().isPatient())
                                                          ? controller.getDoctorSnapshot(appointment.doctorId)
                                                          : controller.findPatientByAppoitment(appointments[index].id),
                                                      builder: (context, snapshot) {
                                                        if (snapshot.connectionState == ConnectionState.waiting) {
                                                          return const SizedBox();
                                                        } else if (snapshot.hasError) {
                                                          return Text('Error: ${snapshot.error}');
                                                        } else {
                                                          if (Get.find<SessionVariablesController>().isPatient()) {
                                                            DocumentSnapshot<Doctor> doctorSnapshot = snapshot.data as DocumentSnapshot<Doctor>;
                                                            Doctor doctor = doctorSnapshot.data() as Doctor;
                                                            return Padding(
                                                              padding: EdgeInsets.only(
                                                                  top: 10,
                                                                  left: 5,
                                                                  right: 5,
                                                                  bottom: (appointments.length - 1 == index) ? 10 : 0),
                                                              child: PatientAppointement.patient(
                                                                documentId: appointments[index].id as String,
                                                                appointment: appointment,
                                                                doctor: doctor,
                                                              ),
                                                            );
                                                          } else {
                                                            DocumentSnapshot<Object?>? documentSnapshot = snapshot.data;
                                                            Patient? patient = Patient.fromJson(documentSnapshot!.data() as Map<String, dynamic>);
                                                            printError(info: documentSnapshot.id);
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
                                                      },
                                                    ),
                                                  );
                                                }
                                              },
                                            );
                                    }
                                  },
                                ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
}

