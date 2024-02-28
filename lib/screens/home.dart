import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/appointment_cont.dart';
import 'package:gestion_patients_flutter/Widgets/side_menu.dart';

class Home extends StatelessWidget{

  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const CustomAppBar(
        title: "Bonjour Badr",
        image: "images/badr.jpg",
      ),
      drawer:const SideMenu( 

        image: "images/badr.jpg", 
        name: "Badr houssy"
      ),

      body: Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.height * 0.02,
          vertical: MediaQuery.of(context).size.height * 0.02
          ),
        child: ListView(
          children: [
            AppointmentCont(title: "Surgery", date: DateTime.now(), docName: "Salim zraidi", image: "images/surgery.png", docImage: "images/badr.jpg"),
            const SizedBox(height: 15,),
            AppointmentCont(title: "Surgery", date: DateTime.now(), docName: "Salim zraidi", image: "images/surgery.png", docImage: "images/badr.jpg"),
            const SizedBox(height: 15,),
            AppointmentCont(title: "Surgery", date: DateTime.now(), docName: "Salim zraidi", image: "images/surgery.png", docImage: "images/badr.jpg"),
            const SizedBox(height: 15,),
            AppointmentCont(title: "Surgery", date: DateTime.now(), docName: "Salim zraidi", image: "images/surgery.png", docImage: "images/badr.jpg"),
            const SizedBox(height: 15,),
            AppointmentCont(title: "Surgery", date: DateTime.now(), docName: "Salim zraidi", image: "images/surgery.png", docImage: "images/badr.jpg"),
            const SizedBox(height: 15,),
            AppointmentCont(title: "Surgery", date: DateTime.now(), docName: "Salim zraidi", image: "images/surgery.png", docImage: "images/badr.jpg"),
            const SizedBox(height: 15,),
            AppointmentCont(title: "Surgery", date: DateTime.now(), docName: "Salim zraidi", image: "images/surgery.png", docImage: "images/badr.jpg"),
          ],
        ),
      ),
      bottomNavigationBar: const ButtomNavBar(),
    );
  } 


}