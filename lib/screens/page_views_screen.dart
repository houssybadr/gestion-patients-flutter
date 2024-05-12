import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/screens/appointments_screen.dart';
import 'package:gestion_patients_flutter/screens/history_screen.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';
import 'package:gestion_patients_flutter/screens/notifications_screen.dart';
import 'package:gestion_patients_flutter/widgets/app_bar.dart';
import 'package:gestion_patients_flutter/widgets/side_menu.dart';

class MainScreen extends GetView {
  const MainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Render web version
            return _buildWebView(context);
          } else {
            // Render mobile version
            return _buildMobileView(context);
          }
        },
      ),
    );
  }

  Widget _buildMobileView(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Get.find<SessionVariablesController>().userFirstName,
        image: "images/badr.jpg",
      ),
      drawer: SideMenu(
        image: "images/badr.jpg",
        name:
            "${Get.find<SessionVariablesController>().userFirstName} ${Get.find<SessionVariablesController>().userLastName}",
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
            // HistoryScreen(),
            // NotificationsScreen(),
          ],
        ),
      ),
    );
  }

  Widget _buildWebView(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Get.find<SessionVariablesController>().userFirstName,
        image: "images/badr.jpg",
      ),
      body: Row(
        children: [
          Expanded(
            flex: 1, // Assign flex to give navigation rail desired space
            child: !Get.find<SessionVariablesController>().isAdmin() ? NavigationRailWidget() : SizedBox(width: 0,), // Provide a non-null default widget when NavigationRailWidget is null // Provide a non-null default widget when NavigationRailWidget is null

          ),
          Expanded(
            flex: 5, // Assign flex to give page view desired space
            child: PageView(
              controller: Get.find<BottomNavBarController>().pageController,
              onPageChanged: Get.find<BottomNavBarController>().onPageChanged,
              children: const [
                HomeScreen(),
                AppointmentsScreen(),
                // HistoryScreen(),
                // NotificationsScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
