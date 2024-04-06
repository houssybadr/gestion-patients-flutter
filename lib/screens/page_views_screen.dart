import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/Widgets/app_bar.dart';
import 'package:gestion_patients_flutter/Widgets/side_menu.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';
import 'package:gestion_patients_flutter/screens/Appointments_Screen.dart';
import 'package:gestion_patients_flutter/screens/History_Screen.dart';
import 'package:gestion_patients_flutter/screens/Notifications_Screen.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Badr",
        image: "images/badr.jpg",
      ),
      drawer: const SideMenu( 
        image: "images/badr.jpg", 
        name: "Badr houssy"
      ),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: PageView(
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
      bottomNavigationBar:const ButtomNavBar(), // Add your bottom navigation bar here
    );
  }
}
