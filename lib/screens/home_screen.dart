import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Widgets/calendarhome.dart';
import '../controllers/session_variables_controller.dart';
import '../Widgets/appoitment_patient.dart';
import '../Widgets/circular_statistiques.dart';
import '../controllers/pendding_appointment_controller.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';
import '../models/patient.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeScreen extends GetView {
  const HomeScreen({super.key});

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
    return  ListView(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * .015),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: CalendarHome(),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * .04),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child:(!Get.find<SessionVariablesController>().isAdmin())? Title(
                color: Theme.of(context).colorScheme.onBackground,
                child: Row(
                  children: [
                   
                    Text(
                      '24'.tr,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w800),
                    ),
                  ],
                )):null,
          ),
          if(!Get.find<SessionVariablesController>().isAdmin())const SizedBox(
            height: 10,
          ),

          if(!Get.find<SessionVariablesController>().isNurse() && !Get.find<SessionVariablesController>().isAdmin())Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: GetBuilder<PenddingAppointmentController>(
              builder: (controller) {

                return StreamBuilder(
                  stream: (Get.find<SessionVariablesController>().isPatient())
                  ?controller.getNextPatientAppointement()
                  :controller.getNextAppointmentsDoctorVersion(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                        return  Center(child:CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)); 
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                      QuerySnapshot querySnapshot = snapshot.data as QuerySnapshot;
                      return (querySnapshot.docs.isEmpty)
                        ?Container(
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
                          child: Center(child: Text("68".tr))
                        )
                        :StreamBuilder(
                          stream: (Get.find<SessionVariablesController>().isPatient())
                          ?controller.getDoctorSnapshot( (querySnapshot.docs[0].data() as Appointment).doctorId)
                          :controller.findPatientByAppoitment(querySnapshot.docs[0].id),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                                return const SizedBox() ;
                              } else if (snapshot.hasError) {
                                return Text('Error: ${snapshot.error}');
                              } else{

                                if((Get.find<SessionVariablesController>().isPatient())){
                                  DocumentSnapshot<Doctor> doctorSnapshot = snapshot.data as DocumentSnapshot<Doctor>;
                                  Doctor doctor=doctorSnapshot.data() as Doctor;
                                  return PatientAppointement.patient(
                                    documentId: querySnapshot.docs[0].id,
                                    appointment: (querySnapshot.docs[0].data() as Appointment), 
                                    doctor: doctor,
                                  );
                                }else{
                                  DocumentSnapshot<Object?>? documentSnapshot = snapshot.data ;
                                  Patient? patient =Patient.fromJson(documentSnapshot!.data() as Map<String, dynamic>) ;
                                  return PatientAppointement.doctor(
                                    documentId: querySnapshot.docs[0].id, 
                                    appointment: Appointment.fromJson(querySnapshot.docs[0].data() as Map<String,dynamic>), 
                                    patient: patient, 
                                    patientId: documentSnapshot.id,
                                  );
                                }
                              }
                            }
                        );
                    }
                  });
              },
          
            ),
          ),
          if(Get.find<SessionVariablesController>().isNurse()) Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: FutureBuilder(
              future: Get.find<PenddingAppointmentController>().getNextAppointmentsNurseVersion(), 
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
                DocumentSnapshot appointmentDocumentSnapshot=snapshot.data!.docs.first;
                
                return StreamBuilder(
                  stream: Get.find<PenddingAppointmentController>().findPatientByAppoitment(appointmentDocumentSnapshot.id,),
                  builder: (context,snapshot){
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SizedBox() ;
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    }
                    DocumentSnapshot<Object?>? patientDocumentSnapshot = snapshot.data ;
                    Patient? patient =Patient.fromJson(patientDocumentSnapshot!.data() as Map<String, dynamic>) ;
                    return PatientAppointement.doctor(
                      documentId: appointmentDocumentSnapshot.id, 
                      appointment: Appointment.fromJson(appointmentDocumentSnapshot.data() as Map<String,dynamic>), 
                      patient: patient, 
                      patientId: patientDocumentSnapshot.id,
                    );
                  }
                );
              }
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * .04),
          if(Get.find<SessionVariablesController>().isPatient())
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: Title(
                color: Theme.of(context).colorScheme.onBackground,
                child: Row(
                  children: [
                    
                    Text(
                      '23'.tr,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                )),
          ),
           if(Get.find<SessionVariablesController>().isPatient())
          const SizedBox(
            height: 10,
          ),
          if(Get.find<SessionVariablesController>().isPatient())
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: GetBuilder<PenddingAppointmentController>(
              builder: (contoller) {
                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Theme.of(context).colorScheme.primary,
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Hero(
                            tag: 'atended-appoitements',
                            child: FutureBuilder<Object>(
                              future: contoller.getAttenddedAppointmentsStatistics(),
                              builder: (context, snapshot) { 
                                if (snapshot.connectionState == ConnectionState.waiting) {
                                  return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)); 
                                } else if (snapshot.hasError) {
                                  return Text('Error: ${snapshot.error}');
                                }
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(
                                      '/apointementsHistoryScreen?historyType=attended&percent=${snapshot.data}',
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: CircularStatistique.normal(
                                      percent: snapshot.data as double,
                                    ),
                                  ),
                                );
                              }
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            "34".tr,
                            style: TextStyle(
                                color: Colors.deepPurple.shade200,
                                fontWeight: FontWeight.bold,
                                fontSize: 15),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Hero(
                            tag: 'canceled-appoitement',
                            child: FutureBuilder<Object>(
                              future: contoller.getCancelledAppointmentsStatistics(),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState == ConnectionState.waiting) {
                                  return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)); 
                                } else if (snapshot.hasError) {
                                  return Text('Error: ${snapshot.error}');
                                }
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed(
                                        '/apointementsHistoryScreen?historyType=canceled&percent=${snapshot.data}');
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: CircularStatistique.red(
                                      percent: snapshot.data as double
                                    )
                                  ),
                                );
                              }
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            "35".tr,
                            style: TextStyle(
                              color: Colors.red.shade200,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              }
            ),
          ),
          if(!Get.find<SessionVariablesController>().isAdmin())const SizedBox(
            height: 10,
          ),
          if(Get.find<SessionVariablesController>().isAdmin())
          Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                ),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
           
                Get.toNamed('/addStaffScreen');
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
                      "Add Staff".tr,  //translation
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
          if(Get.find<SessionVariablesController>().isAdmin())const SizedBox(
            height: 10,
          ),
          if(Get.find<SessionVariablesController>().isAdmin())
          Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                ),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
           
                Get.toNamed('/deleteScreen?kind=nurses');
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
                      "delete nurse".tr,  //translation
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 20),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Icon(
                        Icons.delete_outline_rounded,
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
          if(Get.find<SessionVariablesController>().isAdmin())const SizedBox(
            height: 10,
          ),
          if(Get.find<SessionVariablesController>().isAdmin())
          Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                ),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
           
                Get.toNamed('/deleteScreen?kind=doctors');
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
                      "delete doctor".tr,  //translation
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 20),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Icon(
                        Icons.delete_outline_rounded,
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
          if(Get.find<SessionVariablesController>().isAdmin())const SizedBox(
            height: 10,
          ),
          if(Get.find<SessionVariablesController>().isAdmin())
          Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                ),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
           
                Get.toNamed('/deleteScreen?kind=patients');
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
                      "delete patient".tr,  //translation
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 20),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Icon(
                        Icons.delete_outline_rounded,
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
          if(Get.find<SessionVariablesController>().isAdmin())const SizedBox(
            height: 10,
          ),
        ],
      );
  }

Widget buildWebView(BuildContext context) {
  return SingleChildScrollView(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // First Column for Calendar and Appointments
        if (Get.find<SessionVariablesController>().isPatient())
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * .015),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.height * 0.02,
                ),
                child: CalendarHome(),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * .04),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.height * 0.02,
                ),
                child: Title(
                  color: Theme.of(context).colorScheme.onBackground,
                  child: Row(
                    children: [
                      Text(
                        '24'.tr,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              // Appointment Section
              if (!Get.find<SessionVariablesController>().isNurse())
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.height * 0.02,
                  ),
                  child: GetBuilder<PenddingAppointmentController>(
                    builder: (controller) {
                      return StreamBuilder(
                        stream: (Get.find<SessionVariablesController>()
                                .isPatient())
                            ? controller.getNextPatientAppointement()
                            : controller.getNextAppointmentsDoctorVersion(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                            );
                          } else if (snapshot.hasError) {
                            return Text('Error: ${snapshot.error}');
                          } else {
                            QuerySnapshot querySnapshot =
                                snapshot.data as QuerySnapshot;
                            return (querySnapshot.docs.isEmpty)
                                ? Container(
                                    height: 150,
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .primary,
                                      borderRadius: BorderRadius.circular(15),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black12,
                                          blurRadius: 4,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                    child: Center(child: Text("68".tr)),
                                  )
                                : StreamBuilder(
                                    stream: (Get.find<SessionVariablesController>()
                                            .isPatient())
                                        ? controller.getDoctorSnapshot(
                                            (querySnapshot.docs[0].data()
                                                    as Appointment)
                                                .doctorId)
                                        : controller.findPatientByAppoitment(
                                            querySnapshot.docs[0].id),
                                    builder: (context, snapshot) {
                                      if (snapshot.connectionState ==
                                          ConnectionState.waiting) {
                                        return const SizedBox();
                                      } else if (snapshot.hasError) {
                                        return Text('Error: ${snapshot.error}');
                                      } else {
                                        if ((Get.find<SessionVariablesController>()
                                            .isPatient())) {
                                          DocumentSnapshot<Doctor>
                                              doctorSnapshot =
                                              snapshot.data as DocumentSnapshot<Doctor>;
                                          Doctor doctor = doctorSnapshot
                                              .data() as Doctor;
                                          return PatientAppointement.patient(
                                            documentId: querySnapshot.docs[0].id,
                                            appointment:
                                                (querySnapshot.docs[0]
                                                        .data() as Appointment),
                                            doctor: doctor,
                                          );
                                        } else {
                                          DocumentSnapshot<Object?>?
                                              documentSnapshot = snapshot.data;
                                          Patient? patient = Patient.fromJson(
                                              documentSnapshot!.data()
                                                  as Map<String, dynamic>);
                                          return PatientAppointement.doctor(
                                            documentId: querySnapshot.docs[0].id,
                                            appointment: Appointment.fromJson(
                                                querySnapshot.docs[0].data()
                                                    as Map<String, dynamic>),
                                            patient: patient,
                                            patientId: documentSnapshot.id,
                                          );
                                        }
                                      }
                                    },
                                  );
                          }
                        },
                      );
                    },
                  ),
                ),
                 SizedBox(height: 50),
            ],
          ),
        ),
       
        // Second Column for Circular Statistics (Only for Patient)
       
         
        if (Get.find<SessionVariablesController>().isPatient())
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.height * 0.02,
              ),
              child: GetBuilder<PenddingAppointmentController>(
                builder: (contoller) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Title(
                    color: Theme.of(context).colorScheme.onBackground,
                    child: Text(
                      '23'.tr,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Hero(
                            tag: 'atended-appoitements',
                            child: FutureBuilder<Object>(
                              future: contoller.getAttenddedAppointmentsStatistics(),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState == ConnectionState.waiting) {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: Theme.of(context).colorScheme.secondary,
                                    ),
                                  );
                                } else if (snapshot.hasError) {
                                  return Text('Error: ${snapshot.error}');
                                }
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed('/apointementsHistoryScreen?historyType=attended&percent=${snapshot.data}');
                                  },
                                  child: Column(
                                    children: [
                                      CircularStatistique.normal(
                                        percent: snapshot.data as double,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        '34'.tr,
                                        style: TextStyle(
                                          color: Colors.deepPurple.shade200,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Hero(
                            tag: 'canceled-appoitement',
                            child: FutureBuilder<Object>(
                              future: contoller.getCancelledAppointmentsStatistics(),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState == ConnectionState.waiting) {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      color: Theme.of(context).colorScheme.secondary,
                                    ),
                                  );
                                } else if (snapshot.hasError) {
                                  return Text('Error: ${snapshot.error}');
                                }
                                return GestureDetector(
                                  onTap: () {
                                    Get.toNamed('/apointementsHistoryScreen?historyType=canceled&percent=${snapshot.data}');
                                  },
                                  child: Column(
                                    children: [
                                      CircularStatistique.red(
                                        percent: snapshot.data as double,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        '35'.tr,
                                        style: TextStyle(
                                          color: Colors.red.shade200,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
 if (!Get.find<SessionVariablesController>().isPatient()&&!Get.find<SessionVariablesController>().isAdmin())
Expanded(
child:Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    // Calendar Column
    Expanded(
       flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [ // Adjusted size of the calendar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: CalendarHome(),
              ),
              SizedBox(height: 40),
            ],
      ),
    ),
    // Rest of the Content Column
    Expanded(
      flex: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: Title(
              color: Theme.of(context).colorScheme.onBackground,
              child: Row(
                children: [
                  Text(
                    '24'.tr,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          // Nurse Section
          if (Get.find<SessionVariablesController>().isNurse())
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.height * 0.01,
              ),
              child: FutureBuilder(
                future: Get.find<PenddingAppointmentController>()
                    .getNextAppointmentsNurseVersion(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    );
                  } else if (snapshot.hasError) {
                    printError(info: '${snapshot.error}');
                    return Text('Error: ${snapshot.error}');
                  } else if (snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 30.0),
                        child: Text("68".tr),
                      ),
                    );
                  }
                  DocumentSnapshot appointmentDocumentSnapshot =
                      snapshot.data!.docs.first;
                  return StreamBuilder(
                    stream: Get.find<PenddingAppointmentController>()
                        .findPatientByAppoitment(
                            appointmentDocumentSnapshot.id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const SizedBox();
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      }
                      DocumentSnapshot<Object?>? patientDocumentSnapshot =
                          snapshot.data;
                      Patient? patient = Patient.fromJson(
                          patientDocumentSnapshot!.data()
                              as Map<String, dynamic>);
                      return PatientAppointement.doctor(
                        documentId: appointmentDocumentSnapshot.id,
                        appointment: Appointment.fromJson(
                            appointmentDocumentSnapshot.data()
                                as Map<String, dynamic>),
                        patient: patient,
                        patientId: patientDocumentSnapshot.id,
                      );
                    },
                  );
                },
              ),
            ),
          // Doctor Section
          if (Get.find<SessionVariablesController>().isDoctor())
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.height * 0.01,
              ),
              child: GetBuilder<PenddingAppointmentController>(
                builder: (controller) {
                  return StreamBuilder(
                    stream: controller.getNextAppointmentsDoctorVersion(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        );
                      } else if (snapshot.hasError) {
                        return Text('Error: ${snapshot.error}');
                      } else {
                        QuerySnapshot querySnapshot =
                            snapshot.data as QuerySnapshot;
                        return (querySnapshot.docs.isEmpty)
                            ? Container(
                                height: 150,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .primary,
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 4,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: Center(child: Text("68".tr)),
                              )
                            : StreamBuilder(
                                stream: controller.findPatientByAppoitment(
                                  querySnapshot.docs[0].id,
                                ),
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState ==
                                      ConnectionState.waiting) {
                                    return const SizedBox();
                                  } else if (snapshot.hasError) {
                                    return Text('Error: ${snapshot.error}');
                                  }
                                  DocumentSnapshot<Object?>?
                                      documentSnapshot = snapshot.data;
                                  Patient? patient =
                                      Patient.fromJson(documentSnapshot!
                                          .data() as Map<String, dynamic>);
                                  return PatientAppointement.doctor(
                                    documentId: querySnapshot.docs[0].id,
                                    appointment: Appointment.fromJson(
                                        querySnapshot.docs[0]
                                            .data() as Map<String, dynamic>),
                                    patient: patient,
                                    patientId: documentSnapshot.id,
                                  );
                                },
                              );
                      }
                    },
                  );
                },
              ),
            ),
          SizedBox(height: 10),
        ],
      ),
    ),
  ],
),
 ),



if (!Get.find<SessionVariablesController>().isPatient()&&!Get.find<SessionVariablesController>().isNurse()&&!Get.find<SessionVariablesController>().isDoctor())
Expanded(
child:Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    // Calendar Column
    Expanded(
       flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [ // Adjusted size of the calendar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                child: CalendarHome(),
              ),
              SizedBox(height: 40),
            ],
      ),
    ),
   if (Get.find<SessionVariablesController>().isAdmin()) 
  Expanded(
    flex: 2,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 35,vertical: 10),
      
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () async {
                Get.toNamed('/addStaffScreen');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple.shade100,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Add Staff".tr,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 10),
                  Icon(
                    Icons.add_circle_outline_rounded,
                    size: 50,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                Get.toNamed('/deleteScreen?kind=nurses');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple.shade100,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Delete Nurse".tr,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 10),
                  Icon(
                    Icons.delete_outline_rounded,
                    size: 50,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                Get.toNamed('/deleteScreen?kind=doctors');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple.shade100,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Delete Doctor".tr,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 10),
                  Icon(
                    Icons.delete_outline_rounded,
                    size: 50,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                Get.toNamed('/deleteScreen?kind=patients');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple.shade100,
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Delete Patient".tr,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  SizedBox(height: 10),
                  Icon(
                    Icons.delete_outline_rounded,
                    size: 50,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  ),
      ],
    ),
   ),
      ],
    ),
  );
}}