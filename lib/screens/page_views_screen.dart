import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';
import 'package:gestion_patients_flutter/controllers/session_variables_controller.dart';
import 'package:gestion_patients_flutter/screens/appointments_screen.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';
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
          ],
        ),
      ),
    );
  }

  Widget _buildWebView(BuildContext context) {
    bool isAdmin = Get.find<SessionVariablesController>().isAdmin();
    return Scaffold(
      appBar: CustomAppBar(
        title: Get.find<SessionVariablesController>().userFirstName,
        image: "images/badr.jpg",
      ),
      body: Row(
        children: [
          Expanded(
         flex: isAdmin ? 0 : 1, // Assign flex only if user is not an admin
          child: isAdmin
              ? SizedBox.shrink() // Use a zero-sized container if user is admin
              : NavigationRailWidget(),
          ),
          Expanded(
            flex: isAdmin ? 5 : 5, // Assign flex to give page view desired space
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
