import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/pendding_appointment_controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/dao/appoitement_dao.dart';
import 'package:gestion_patients_flutter/dao/doctor_dao.dart';
import 'package:gestion_patients_flutter/dao/patient_dao.dart';
import 'package:gestion_patients_flutter/models/appointment.dart';
import 'package:gestion_patients_flutter/models/enums/filtre.dart';
import 'package:gestion_patients_flutter/models/enums/state.dart';
import 'package:gestion_patients_flutter/screens/alert_dialog.dart';
import 'package:get/get.dart';

class AddAppointementController extends GetxController {
  //*****************for the drop down logic*********************//
  List<String> departmets = [
    "81".tr,
    "82".tr,
    "83".tr,
    "84".tr,
  ];
  
  String? selecteddepartment;  
  void changetheselected(String? value){
    final String value2=value!.toLowerCase().trim();
    if(value2=="ophtalmology" || value2=="ophtalmologie" || value2=="طب العيون"){
      selecteddepartment="ophtalmologie";
    }else if(value2=="gynécologie" || value2=="gynecology" || value2=="طب النساء والتوليد"){
      selecteddepartment="gynécologie";
    }else if(value2=="cardiology" || value2=="cardiologie" || value2=="طب القلب"){
      selecteddepartment="cardiologie";
    }else if(value2=="neurologie" || value2=="neurology" || value2=="طب الأعصاب"){
      selecteddepartment="neurologie";
    }
    printError(info: selecteddepartment!);
    update();
  }

  List<String> appointkinds = [
    "66".tr,
    "67".tr,
    "71".tr,
    "73".tr,
    "72".tr,
    "74".tr
  ];

  List<String> appointementkindsforpatient= [
    "66".tr,
    "72".tr,
    "73".tr
  ];

  
  String? selectedkind;  
  void changetheselectedkind(String? value){
    selectedkind = value;
    update();
  }

  //****************date inputs**********************************//
  //if you have some date that you want to obscure

  bool decideWhichDayToEnable(DateTime day) {
    if (day.year < DateTime.now().year) {
      false;
    } else {
      if (day.month < DateTime.now().month) {
        return false;
      } else {
        if (day.day < DateTime.now().day) {
          return false;
        } else {
          return true;
        }
      }
    }
    return true;
  }

  //date choosing pop up
  Future<void> choosedatefromcalendar(
      BuildContext context, TextEditingController controller) async {
    //picking date
    DateTime? pickeddate = await showDatePicker(
        context: context,
        firstDate: DateTime(DateTime.now().year,DateTime.now().month),
        lastDate: DateTime(DateTime.now().year + 50),
        initialEntryMode: DatePickerEntryMode.calendarOnly,
        selectableDayPredicate: decideWhichDayToEnable);
    if (pickeddate != null) {
      String month = '';
      String day = '';
      if(pickeddate.month<10){
        month = '0${pickeddate.month}';
      }else{ 
        month = '${pickeddate.month}';
      }
      if(pickeddate.day<10){
        day = '0${pickeddate.day}';
      }else{
        day = '${pickeddate.day}';
      }
      controller.text =
          "${pickeddate.year}-$month-$day";
    }
  }

  //***************************adding the appointment to the datebase*****************//
  
  Future<void> patientaddappointment({
    required BuildContext context,
    required String date,}) async{

    try {
      
      showDialog(
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
            barrierDismissible: false);
      DoctorDao doctordao = DoctorDao();
      AppoitementDao appoitementdao = AppoitementDao(Get.find<SessionVariablesController>().userId);

      String thechosendoctorid = await doctordao.getRandomDoctorByDep(selecteddepartment);

      Filtre filtreaftreparse = Filtre.consultation;

      switch(selectedkind){
        case 'surgery':
          filtreaftreparse = Filtre.surgery;
          break;
        case 'consultation':
          filtreaftreparse = Filtre.consultation;
          break;
        case "follow up consultation":
          filtreaftreparse=Filtre.followUpConsultaion;
        break;
        case "medical exam" :
          filtreaftreparse=Filtre.medicalExam;
        break;
        case "surgery follow up":
          filtreaftreparse=Filtre.surgeryFollowUp;
        break;
        case "urgency":
          filtreaftreparse=Filtre.urgency;
        break;
      }

      Appointment appointmentcreated = Appointment(date: Timestamp.fromMillisecondsSinceEpoch(DateTime.parse(date).millisecondsSinceEpoch)
        ,filtre: filtreaftreparse
        ,doctorId: thechosendoctorid
        ,state: appointmentState.waiting, 
        report: null
      );

      await appoitementdao.addappointment(appointment: appointmentcreated);
     
      Navigator.pop(context);

      CustomAlertDialog.show(
        context: context,
        message: "the appointment is added successfully", //to translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );

    } catch (e) {
      e.printError();
      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "Some thing is wrong try again", //to translation
        type: AlertType.warning,
        onTap: () {
        Navigator.pop(context);
      });
    }
  }

  //**********************************************//
  Future<void> doctoraddappointment({
    required BuildContext context,
    required String email,
    required String date
  }) async{
    
    try {

      showDialog(
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
      barrierDismissible: false);

      String patientid = await PatientDao().getPatientId(email: email);
      
      AppoitementDao appoitementdao = AppoitementDao(patientid);

      String thechosendoctorid = Get.find<SessionVariablesController>().userId;

      Filtre filtreaftreparse = Filtre.consultation;

      switch(selectedkind){
        case 'surgery':
          filtreaftreparse = Filtre.surgery;
          break;
        case 'consultation':
          filtreaftreparse = Filtre.consultation;
          break;
        case "follow up consultation":
          filtreaftreparse=Filtre.followUpConsultaion;
        break;
        case "medical exam" :
          filtreaftreparse=Filtre.medicalExam;
        break;
        case "surgery follow up":
          filtreaftreparse=Filtre.surgeryFollowUp;
        break;
        case "urgency":
          filtreaftreparse=Filtre.urgency;
        break;
      }

      Appointment appointmentcreated = Appointment(date: Timestamp.fromMillisecondsSinceEpoch(DateTime.parse(date).millisecondsSinceEpoch)
        ,filtre: filtreaftreparse
        ,doctorId: thechosendoctorid
        ,state: appointmentState.waiting, 
        report: null
      );

      await appoitementdao.addappointment(appointment: appointmentcreated);

      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "the appointment is added successfully", //to translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );


    } catch (e) {
      e.printError();
      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "there is something wrong,please try again", //to translation
        type: AlertType.warning,
        onTap: () {
        Navigator.pop(context);
      });
    }

  }

  //**************************************change the date of the appointment */
  Future<void> modifyappointmentforpatient(
    BuildContext context,
    String newdate,
    String appointment
  ) async {
    try {
      showDialog(
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
            barrierDismissible: false);

      AppoitementDao appoitementdao = AppoitementDao(Get.find<SessionVariablesController>().userId);


      
      await appoitementdao.setdate(date: DateTime.parse(newdate), documentId: appointment);

      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "the date is modified successfully", //to translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );


    } catch (e) {
      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "there is an error.try again please", //to translation
        type: AlertType.warning,
        onTap: () {
          Navigator.pop(context);
        }
      );
    }
  }

  //**************************************schedual another appointment */
  Future<void> schedualanotherappoint({
    required BuildContext context,
    required String patientID,
    required String date
  }) async{
    
    try {

      showDialog(
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
      barrierDismissible: false);
      
      AppoitementDao appoitementdao = AppoitementDao(patientID);

      String thechosendoctorid = Get.find<SessionVariablesController>().userId;

      Filtre filtreaftreparse = Filtre.consultation;

      switch(selectedkind){
        case 'surgery':
          filtreaftreparse = Filtre.surgery;
          break;
        case 'consultation':
          filtreaftreparse = Filtre.consultation;
          break;
        case "follow up consultation":
          filtreaftreparse=Filtre.followUpConsultaion;
        break;
        case "medical exam" :
          filtreaftreparse=Filtre.medicalExam;
        break;
        case "surgery follow up":
          filtreaftreparse=Filtre.surgeryFollowUp;
        break;
        case "urgency":
          filtreaftreparse=Filtre.urgency;
        break;
      }

      Appointment appointmentcreated = Appointment(date: Timestamp.fromMillisecondsSinceEpoch(DateTime.parse(date).millisecondsSinceEpoch)
        ,filtre: filtreaftreparse
        ,doctorId: thechosendoctorid
        ,state: appointmentState.waiting, 
        report: null
      );

      await appoitementdao.addappointment(appointment: appointmentcreated);

      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "the appointment is added successfully", //to translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );


    } catch (e) {
      e.printError();
      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "there is something wrong,please try again", //to translation
        type: AlertType.warning,
        onTap: () {
        Navigator.pop(context);
      });
    }

  }

  Future<void> schedualanotherappointnurse({
    required BuildContext context,
    required String patientID,
    required String date
  }) async{
    
    try {

      showDialog(
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
      barrierDismissible: false);

      DoctorDao doctordao = DoctorDao();
      
      AppoitementDao appoitementdao = AppoitementDao(patientID);

      String thechosendoctorid = await doctordao.getRandomDoctorByDep(Get.find<SessionVariablesController>().nurse.department.dlabel);

      Filtre filtreaftreparse = Filtre.consultation;

      switch(selectedkind){
        case 'surgery':
          filtreaftreparse = Filtre.surgery;
          break;
        case 'consultation':
          filtreaftreparse = Filtre.consultation;
          break;
        case "follow up consultation":
          filtreaftreparse=Filtre.followUpConsultaion;
        break;
        case "medical exam" :
          filtreaftreparse=Filtre.medicalExam;
        break;
        case "surgery follow up":
          filtreaftreparse=Filtre.surgeryFollowUp;
        break;
        case "urgency":
          filtreaftreparse=Filtre.urgency;
        break;
      }

      Appointment appointmentcreated = Appointment(date: Timestamp.fromMillisecondsSinceEpoch(DateTime.parse(date).millisecondsSinceEpoch)
        ,filtre: filtreaftreparse
        ,doctorId: thechosendoctorid
        ,state: appointmentState.waiting, 
        report: null
      );

      await appoitementdao.addappointment(appointment: appointmentcreated);

      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "the appointment is added successfully", //to translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );


    } catch (e) {
      e.printError();
      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "there is something wrong,please try again", //to translation
        type: AlertType.warning,
        onTap: () {
        Navigator.pop(context);
      });
    }

  }

  Future<void> nurseaddappointment({
    required BuildContext context,
    required String email,
    required String date
  }) async{
    
    try {

      showDialog(
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
      barrierDismissible: false);

      DoctorDao doctordao = DoctorDao();

      String patientid = await PatientDao().getPatientId(email: email);
      
      AppoitementDao appoitementdao = AppoitementDao(patientid);

      String thechosendoctorid = await doctordao.getRandomDoctorByDep(selecteddepartment);

      Filtre filtreaftreparse = Filtre.consultation;

      switch(selectedkind){
        case 'surgery':
          filtreaftreparse = Filtre.surgery;
          break;
        case 'consultation':
          filtreaftreparse = Filtre.consultation;
          break;
        case "follow up consultation":
          filtreaftreparse=Filtre.followUpConsultaion;
        break;
        case "medical exam" :
          filtreaftreparse=Filtre.medicalExam;
        break;
        case "surgery follow up":
          filtreaftreparse=Filtre.surgeryFollowUp;
        break;
        case "urgency":
          filtreaftreparse=Filtre.urgency;
        break;
      }

      Appointment appointmentcreated = Appointment(date: Timestamp.fromMillisecondsSinceEpoch(DateTime.parse(date).millisecondsSinceEpoch)
        ,filtre: filtreaftreparse
        ,doctorId: thechosendoctorid
        ,state: appointmentState.waiting, 
        report: null
      );

      await appoitementdao.addappointment(appointment: appointmentcreated);

      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "the appointment is added successfully", //to translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );


    } catch (e) {
      e.printError();
      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "there is something wrong,please try again", //to translation
        type: AlertType.warning,
        onTap: () {
        Navigator.pop(context);
      });
    }

  }

  Future<void> modifyappointmentfornurse(
    BuildContext context,
    String newdate,
    String appointment
  ) async {
    try {
      showDialog(
            context: context,
            builder: (context) {
              return Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
            barrierDismissible: false);

      final patientid = await Get.find<PenddingAppointmentController>().findPatientIDByAppoitment(appointment);

      AppoitementDao appoitementdao = AppoitementDao(patientid);

      
      await appoitementdao.setdate(date: DateTime.parse(newdate), documentId: appointment);

      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "the date is modified successfully", //to translation
        type: AlertType.comfirmation,
        onTap: () {
          Navigator.pop(context);
          Get.back();
        }
      );


    } catch (e) {
      Navigator.pop(context);
      CustomAlertDialog.show(
        context: context,
        message: "there is an error.try again please", //to translation
        type: AlertType.warning,
        onTap: () {
          Navigator.pop(context);
        }
      );
    }
  }

}
