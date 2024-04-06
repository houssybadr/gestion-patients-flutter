import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:gestion_patients_flutter/screens/add_appointement_screen.dart';
import 'package:get/get.dart';

import '../Widgets/app_bar.dart';
import '../Widgets/appoitment_patient.dart';
import '../Widgets/side_menu.dart';
import '../controllers/pendding_appointment_controller.dart';

class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return   Scaffold(
      appBar:const CustomAppBar(
        title: "Badr",
        image: "images/badr.jpg",
      ),
      drawer:const SideMenu( 
        image: "images/badr.jpg", 
        name: "Badr houssy"
      ),
      bottomNavigationBar:const ButtomNavBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10,),
          Padding(
            padding:  EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.02,
              right: MediaQuery.of(context).size.height * 0.02,
              top: 20
            ),
          
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () {
                Get.to(
                  ()=>const AddAppointement(),
                  duration:const Duration(milliseconds: 600),
                  transition: Transition.downToUp,
                );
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
                  crossAxisAlignment:  CrossAxisAlignment.center,
                  children: 
                  [
                    Text(
                      "40".tr,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 20
                      ),
                    ),
                    const SizedBox(height: 10,),
                    Icon(
                      Icons.add_circle_outline_rounded,
                      size: 50,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    const SizedBox(height: 10,),
                    
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 15,),
          Padding(
            padding:  EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.02,
              right: MediaQuery.of(context).size.height * 0.02,
              top: 10,
              bottom: 7
            ),
            child: Title(
              color: Theme.of(context).colorScheme.onBackground, 
              child: Text(
                '41'.tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              )
            ),
          ),
          GetBuilder<PenddingAppointmentContr>(
            builder: (controller) {
              return Expanded(
                child:Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.height * 0.02-5,
                    right: MediaQuery.of(context).size.height * 0.02-5,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      decoration:const BoxDecoration(
                        color: Colors.transparent,
                      ),
                      child: ListView.builder(
                        itemCount: controller.appointment.length,
                        itemBuilder:(context, index) {
                          return Padding(
                            padding: EdgeInsets.only(
                              top: 10,
                              left: 5,
                              right: 5,
                              bottom: (controller.appointment[index+1]==null)?10:0
                            ),
                            child: PatientAppointement(
                              title: controller.appointment[index]!.elementAt(0),
                              date: DateTime.parse(controller.appointment[index]!.elementAt(1)),
                              docName: controller.appointment[index]!.elementAt(2),
                              image: controller.appointment[index]!.elementAt(3),
                              docImage: controller.appointment[index]!.elementAt(4),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                )
              );
            }
          ),
        ],
        
      ),
      
      
    );
  }
}
