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
    // Icons.history_rounded,
    // Icons.notifications,
  ];

  late List<String> labels = [
    '26',
    '27',
    // '28',
    // '29',
  ];

  late PageController pageController;

  var selectedIndex = 0;

  // List of pages corresponding to the navigation items
  final List<Widget> pages = const [
    HomeScreen(),
    AppointmentsScreen(),
    // HistoryScreen(),
    // NotificationsScreen(),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: selectedIndex);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void updateIndex(int index) {
    if (selectedIndex != index) {
      selectedIndex = index;
      // Trigger UI rebuild
      update();
    }
  }

  void navigateToPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.ease,
    );
  }

  // Define onPageChanged method
  void onPageChanged(int index) {
    updateIndex(index);
  }
}
