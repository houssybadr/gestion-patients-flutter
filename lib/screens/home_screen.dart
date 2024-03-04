import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/calendarhome.dart';
//import 'package:gestion_patients_flutter/Widgets/appointment_cont.dart';
import 'package:gestion_patients_flutter/Widgets/side_menu.dart';
import 'package:get/get.dart';

import '../Widgets/Buttom_Nav.dart';
import '../Widgets/appoitment_patient.dart';
import '../Widgets/circular_statistiques.dart';
import 'atended_appointements_screen.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:const CustomAppBar(
        title: "Badr",
        image: "images/badr.jpg",
      ),
      drawer:const SideMenu( 
        image: "images/badr.jpg", 
        name: "Badr houssy"
      ),

      body: ListView(
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * .015),
          Padding(
            padding:  EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: CalendarHome(),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * .04),
          Padding(
            padding:  EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),              child: Title(
              color: Theme.of(context).colorScheme.onBackground, 
              child: Text(
                '24'.tr,
                style:const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800
                ),
              )
            ),
          ),
          const SizedBox(height: 10,),
          Padding(
            padding:  EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: PatientAppointement(
              title: "Surgery", 
              date: DateTime.now(), 
              docName: "Imad Skalo", 
              image: "images/surgery.png", 
              docImage: "images/badr.jpg"
            ),
          ),
          SizedBox(height: MediaQuery.of(context).size.height * .04),
          Padding(
            padding:  EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.height * 0.02,
            ),
            child: Title(
              color: Theme.of(context).colorScheme.onBackground, 
              child: Text(
                '23'.tr,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              )
            ),
          ),
          const SizedBox(height: 10,),
          Padding(
            padding:  EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.height * 0.02,
              ),
            child: Container(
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
              
              padding:const EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: 
                [
                  Column(
                    children: [
                      Hero(
                        
                        tag: 'atended-appoitements',
                        child: GestureDetector(
                          onTap: () {
                            Get.to(
                              ()=>const AtendedAppointementsScreen(),
                              transition: Transition.downToUp, // Set the transition type
                              duration: Duration(milliseconds: 600), // Set the transition duration
                              arguments: {'heroTag': 'atended-appoitements'
                            }, // Pass hero tag as arguments
                            );
                          },
                          child: CircularStatistique.normal(
                            percent: 0.7,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10,),
                      Text(
                        "R/V attendu",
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
                      CircularStatistique.red(percent: 0.3),
                      const SizedBox(height: 10,),
                      Text(
                        "R/V anullè",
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
            ),
          )
        ],
      ),
      bottomNavigationBar: const ButtomNavBar(),

    );
  } 


}

