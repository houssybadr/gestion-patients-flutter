import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavBarController extends GetxController {
  final List<IconData> icons = [
    Icons.home,
    Icons.add,
    Icons.history,
    Icons.notifications,
  ];

  final List<String> labels = [
    'Home',
    'Rendez-vous',
    'Historique',
    'notification',
  ];

  var selectedIndex = 0.obs;

  void updateIndex(int index) {
    selectedIndex.value = index;
  }

  // void navigateToScreen(int index) {
  //   switch (index) {
  //     case 0:
  //       Get.to(() => HomeScreen());
  //       break;
  //     case 1:
  //       Get.to(() => AppointmentScreen());
  //       break;
  //     case 2:
  //       Get.to(() => HistoryScreen());
  //       break;
  //     default:
  //       break;
  //   }
  // }
}