import 'package:gestion_patients_flutter/bindings/add_appointement_binding.dart';
import 'package:gestion_patients_flutter/bindings/add_report_screen_bindings.dart';
import 'package:gestion_patients_flutter/bindings/appoitement_history_screen_binding.dart';
import 'package:gestion_patients_flutter/bindings/auhtentification_screens_bindings.dart';
import 'package:gestion_patients_flutter/bindings/delete_binding.dart';
import 'package:gestion_patients_flutter/bindings/main_screen_bindings.dart';
import 'package:gestion_patients_flutter/screens/add_report_screen.dart';
import 'package:gestion_patients_flutter/screens/appointement_history_screen.dart';
import 'package:gestion_patients_flutter/screens/delete_screen.dart';
import 'package:gestion_patients_flutter/screens/login_screen.dart';
import 'package:gestion_patients_flutter/screens/page_views_screen.dart';
import 'package:gestion_patients_flutter/screens/reset_password.dart';
import 'package:gestion_patients_flutter/screens/sign_up_screen.dart';
import 'package:get/get.dart';

import '../bindings/add_staff_bindings.dart';
import '../screens/add_appointement_screen.dart';
import '../screens/add_staff_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: "/mainScreen",
      page: () => const MainScreen(),
      binding: MainScreenBindings(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: '/addReportScreen',
      page: () => AddReportScreen(),
      binding: AddReportScreenBinding(),
      transitionDuration: const Duration(milliseconds: 600),
      transition: Transition.downToUp,
    ),
    GetPage(
        name: '/addApointementScreen',
        page: () => AddAppointementScreen(),
        transitionDuration: const Duration(milliseconds: 600),
        transition: Transition.downToUp,
        binding: AddApoitementScreenBinding()),
    GetPage(
      name: '/apointementsHistoryScreen',
      page: () => const AppointementsHistoryScreen(),
      binding: AppointementHistoryScreenBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 450),
    ),
     GetPage(
      name: '/addStaffScreen',
      page: () =>  AddStaffScreen(),
      binding: AddStaffBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 450),
    ),
    GetPage(
      name: '/deleteScreen',
      page: () => DeleteScreen(),
      binding: DeleteBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 450),
    ),
    GetPage(
        name: "/",
        page: () => LoginScreen(),
        binding: AuthentificationBindings(),
        transition: Transition.leftToRight,
        children: [
          GetPage(
              name: "/signUpScreen",
              page: () => SignUpScreen(),
              transition: Transition.fadeIn),
          GetPage(
              name: "/resetPasswordScreen",
              page: () => ResetPasswordScreen(),
              transition: Transition.fadeIn)
        ]),
  ];
}
