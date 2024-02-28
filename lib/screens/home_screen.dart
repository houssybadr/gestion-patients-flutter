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
                    CircularStatistique.normal(
                      percent: 0.7,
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
           )
          ],
        ),
      ),
      bottomNavigationBar: const ButtomNavBar(),

    );
  } 


}

// ignore: must_be_immutable
class CircularStatistique extends StatelessWidget {

  double percent=0;
  Color? _color;
  late Color _backgroundColor;
  late Color _centerColor;
  CircularStatistique.normal({
    super.key,
    required this.percent,
  });
  CircularStatistique.red({
    super.key,
    required this.percent,
   
  }){
    _centerColor=Colors.red.shade300;
    _backgroundColor=Colors.red.shade100;
    _color =Colors.red;
  }


  

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      animation: true,
      animationDuration: 1100,
      radius: MediaQuery.of(context).size.width* .19,
      percent: percent,
      progressColor:_color??Theme.of(context).colorScheme.secondary,
      backgroundColor: _color==null?Colors.deepPurple.shade100:_backgroundColor,
      lineWidth: 16,
      circularStrokeCap: CircularStrokeCap.round,
      center: Text(
        "${percent*100}%",
        style: TextStyle(
          color: _color==null?Colors.deepPurple.shade300:_centerColor,
          fontWeight: FontWeight.w800,
          fontSize: 20),
        ),
    );
  }
}