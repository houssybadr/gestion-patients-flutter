import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/screens/appointments_screen.dart';
import 'package:gestion_patients_flutter/screens/History_Screen.dart';
import 'package:gestion_patients_flutter/screens/Notifications_Screen.dart';
import 'package:gestion_patients_flutter/screens/home_screen.dart';
import 'package:get/get.dart';

class BottomNavBarController extends GetxController {
  final List<IconData> icons = [
    Icons.home,
    Icons.add_box_rounded,
    Icons.history,
    Icons.notifications,
  ];

  final List<String> labels = [
    '26'.tr,
    '27'.tr,
    '28'.tr,
    '29'.tr,
  ];

  var selectedIndex = 0.obs;

 @override
  void onInit() {
    super.onInit();
    // Set the default page to the home page when the controller is initialized
    updateIndex(0);
  }

  void updateIndex(int index) {
    if (selectedIndex.value != index) {
      selectedIndex.value = index;
        update();
    }
  }

  void navigateToPage(int index) {
  switch (index) {
    case 0:
      Get.offAll(() => HomeScreen(),transition: Transition.fade);
      break;
    case 1:
      Get.offAll(() =>AppointmentsScreen(),transition: Transition.fade);
      break;
    case 2:
      Get.offAll(() =>const AppointmentScreen(),transition: Transition.noTransition);
      break;
    case 3:
      Get.offAll(() =>NotificationsScreen(),transition: Transition.fade);
      break;
    default:
      break;
  }
}

}
