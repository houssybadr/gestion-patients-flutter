import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/screens/appointments_screen.dart';
import 'package:gestion_patients_flutter/screens/History_Screen.dart';
import 'package:gestion_patients_flutter/screens/Notifications_Screen.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';
import 'package:get/get.dart';

class BottomNavBarController extends GetxController {
  final List<IconData> icons = [
    Icons.home_filled,
    Icons.add_box_rounded,
    Icons.history_rounded,
    Icons.notifications,
  ];

  final List<String> labels = [
    '26'.tr,
    '27'.tr,
    '28'.tr,
    '29'.tr,
  ];

  var selectedIndex = 0;

 @override
  void onInit() {
    super.onInit();
    // Set the default page to the home page when the controller is initialized
    updateIndex(0);
  }

  void updateIndex(int index) {
    if (selectedIndex != index) {
      selectedIndex = index;
        update();
    }
  }

  void navigateToPage(int index) {
  switch (index) {
    case 0:
      Get.offAll(() => const HomeScreen(),transition: Transition.fade);
      break;
    case 1:
      Get.offAll(() =>const AppointmentsScreen(),transition: Transition.fade);
      break;
    case 2:
      Get.offAll(() =>const HistoryScreen(),transition: Transition.fade);
      break;
    case 3:
      Get.offAll(() =>const NotificationsScreen(),transition: Transition.fade);
      break;
    default:
      break;
  }
}

}
