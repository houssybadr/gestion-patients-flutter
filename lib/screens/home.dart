import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/appointment_cont.dart';
import 'package:gestion_patients_flutter/Widgets/side_menu.dart';

class Home extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "f",
        image: "",
      ),
      body: AppointmentCont(title: "sd", date: DateTime.now(), docName: "qwe", image: "images/badr.jpg", docImage: "images/badr.jpg"),
      drawer: SideMenu(headerColor: Colors.black12, bodyColor: Colors.black12, bodyTextColor: Colors.black26, image: "images/badr.jpg", name: "images/badr.jpg"),
      
    );
  }

}