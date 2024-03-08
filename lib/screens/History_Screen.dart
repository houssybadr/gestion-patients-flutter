import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:gestion_patients_flutter/Widgets/Button.dart';
import 'package:gestion_patients_flutter/Widgets/appointment_cont.dart';
import 'package:gestion_patients_flutter/controllers/pendding_appointment_controller.dart';
import 'package:get/get.dart';

import '../Widgets/app_bar.dart';
import '../Widgets/side_menu.dart';

class AppointmentScreen extends StatelessWidget {
  
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PenddingAppointmentContr>(
      builder : (controller){
        return Scaffold(
          appBar: const CustomAppBar(
            title: "Badr",
            image: "images/badr.jpg",
          ),
          drawer: const SideMenu( 
            image: "images/badr.jpg", 
            name: "Badr houssy"
          ),
          body: controller.checkifempty()
          ?ListView(
            children : [
              SizedBox(height: MediaQuery.of(context).size.height * .015),
              Button(onTap: (){}, text: "+", height: 20),
              SizedBox(height: MediaQuery.of(context).size.height * .04),
              Padding(
                padding:  EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.height * 0.02,
                ),              child: Title(
                  color: Theme.of(context).colorScheme.onBackground, 
                  child: Text(
                    "100".tr,
                    style:const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800
                    ),
                  )
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * .04),
              ListView.builder(
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.02,
                      right: MediaQuery.of(context).size.height * 0.02,
                      bottom: 10
                    ),
                    child: AppointmentCont(
                      title: controller.appointment[index]!.elementAt(index),
                      date: DateTime.parse(controller.appointment[index]!.elementAt(index + 1)),
                      docName: controller.appointment[index]!.elementAt(index + 2),
                      image: controller.appointment[index]!.elementAt(index + 3),
                      docImage: controller.appointment[index]!.elementAt(index + 4),
                    ),
                  );
                },
                itemCount: controller.appointment.length,
              ),
            ]
          )
          :const Center(
            child: Text(
              'Appointments Page',
              style: TextStyle(fontSize: 20.0),
            ),
          ),
          bottomNavigationBar: const ButtomNavBar(),
        );
      }
    );  
  }
}