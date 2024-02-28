import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/appointment_cont.dart';
import 'package:gestion_patients_flutter/Widgets/side_menu.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../Widgets/Buttom_Nav.dart';

class HomeScreen extends StatelessWidget{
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
           Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Theme.of(context).colorScheme.primary,
            ),
            padding:const EdgeInsets.symmetric(vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: 
              [
                Column(
                  children: [
                    CircularPercentIndicator(
                      animation: true,
                      animationDuration: 1100,
                      radius: MediaQuery.of(context).size.width* .2,
                      percent: 0.7,
                      progressColor: Theme.of(context).colorScheme.secondary,
                      backgroundColor: Colors.deepPurple.shade100,
                      lineWidth: 17,
                      circularStrokeCap: CircularStrokeCap.round,
                      center: Text(
                        "60%",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 20),
                        ),
                    ),
                    const SizedBox(height: 10,),
                    Text(
                      "Rendez-vous attendu",
                      style: TextStyle(
                          color: Colors.deepPurple.shade200,
                          fontWeight: FontWeight.bold,
                          fontSize: 15
                      ),
                    ),

                  ],
                ),
                const SizedBox(width: 10,),
                Column(
                  children: [
                    CircularPercentIndicator(
                       animation: true,
                      animationDuration: 1100,
                      radius: MediaQuery.of(context).size.width* .2,
                      percent: 0.3,
                      progressColor: Colors.red,
                      backgroundColor: Colors.red.shade100,
                      lineWidth: 17,
                      circularStrokeCap: CircularStrokeCap.round,
                      center: Text(
                        "30%",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 20),
                        ),
                    ),
                    const SizedBox(height: 10,),
                    Text(
                      "Rendez-vous anullè",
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
           )
          ],
        ),
      ),
      bottomNavigationBar: const ButtomNavBar(),

    );
  } 


}