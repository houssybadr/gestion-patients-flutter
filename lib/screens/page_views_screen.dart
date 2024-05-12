import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/side_menu.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';
import 'package:gestion_patients_flutter/screens/appointments_screen.dart';
import 'package:gestion_patients_flutter/screens/History_Screen.dart';
import 'package:gestion_patients_flutter/screens/Notifications_Screen.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';

import '../controllers/session_variables_controller.dart';


class MainScreen extends GetView {
  const MainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  CustomAppBar(
        title: Get.find<SessionVariablesController>().userFirstName,
        image: "images/badr.jpg",
      ),
      drawer:  SideMenu(
        image: "images/badr.jpg", 
        name: "${Get.find<SessionVariablesController>().userFirstName} ${Get.find<SessionVariablesController>().userLastName}"
      ),
      bottomNavigationBar: !Get.find<SessionVariablesController>().isAdmin()?const ButtomNavBar():null,
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: PageView(
          pageSnapping: true,
          allowImplicitScrolling: false,
          controller: Get.find<BottomNavBarController>().pageController,
          onPageChanged: Get.find<BottomNavBarController>().onPageChanged,
          children: const [
            HomeScreen(),
            AppointmentsScreen(),
            HistoryScreen(),
            NotificationsScreen(),
          ],
        ),
      ),
    );
  }
}
