import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAppointementController extends GetxController {
  void rr(TextEditingController controller) {
    print(controller.text);
  }
  //*****************for the drop down logic*********************//
  /* List<String> departmets = [
    "ophtalmologie",
    "cardiologie",
  ];
  String? selecteddepartment;  
  void changetheselected(String? value){
    selecteddepartment = value;
    print(selecteddepartment);
  } */

  /* List<String> appointkinds = [
    "ophtalmologie",
    "cardiologie",
  ];
  String? selectedkind;  
  void changetheselectedkind(String? value){
    selectedkind = value;
    print(selectedkind);
  } */

  //****************date inputs**********************************//
  //if you have some date that you want to obscure
  //the list below is a example
  List<DateTime> datestogrey = [
    DateTime(2024, 4, 7),
    DateTime(2024, 4, 8),
    DateTime(2024, 4, 9),
  ];

  bool decideWhichDayToEnable(DateTime day) {
    //this test if the date is in the list it must be greyed with false statement else making it clickabel
    if (datestogrey.contains(day)) {
      return false;
    }
    return true;
  }

  //date choosing pop up
  Future<void> choosedatefromcalendar(
      BuildContext context, TextEditingController controller) async {
    //picking date
    DateTime? pickeddate = await showDatePicker(
        context: context,
        firstDate: DateTime(DateTime.now().year - 50),
        lastDate: DateTime(DateTime.now().year + 50),
        initialEntryMode: DatePickerEntryMode.calendarOnly,
        selectableDayPredicate: decideWhichDayToEnable);
    if (pickeddate != null) {
      controller.text =
          "${pickeddate.day}/${pickeddate.month}/${pickeddate.year}";
    }
  }
}
