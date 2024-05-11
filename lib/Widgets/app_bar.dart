import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/authentification_controller.dart';
import 'package:gestion_patients_flutter/controllers/dark_light_mode_controller.dart';
import 'package:get/get.dart';

import '../screens/language_bottom_sheet.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? image;
  final String? title;

  const CustomAppBar({
    Key? key,
    this.title,
    this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          // For mobile layout
          return buildMobileAppBar(context);
        } else {
          // For web layout
          return buildWebAppBar(context);
        }
      },
    );
  }

  AppBar buildMobileAppBar(BuildContext context) {
    return AppBar(
      title: Text("${"25".tr} ${title ?? ''}"),
      leading: image == null
          ? null
          : Padding(
              padding: const EdgeInsets.all(9.0),
              child: Builder(builder: (context) {
                return InkWell(
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },
                  child: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                    backgroundImage: AssetImage(image ?? ''),
                    radius: 50,
                  ),
                );
              }),
            ),
      toolbarHeight: 55,
      actions: [
        IconButton(
          onPressed: () {
            LangugeSheet.up(context);
          },
          icon: const Icon(Icons.language_sharp),
          iconSize: 30,
        ),
        GetBuilder<DarkLightModeController>(
          builder: (controller) {
            return IconButton(
              onPressed: () {
                controller.modeToggle();
              },
              icon: controller.themeModeIcon,
              iconSize: 30,
            );
          },
        ),
      ],
    );
  }

  AppBar buildWebAppBar(BuildContext context) {
    return AppBar(
      title: Text("${"25".tr} ${title ?? ''}"),
      leading: image == null
          ? null
          : Padding(
              padding: const EdgeInsets.all(9.0),
              child: Builder(builder: (context) {
                return InkWell(
                  onTap: () {
                    Scaffold.of(context).openDrawer();
                  },
                  child: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                    backgroundImage: AssetImage(image ?? ''),
                    radius: 50,
                  ),
                );
              }),
            ),
      toolbarHeight: 55,
      actions: [
        IconButton(
          onPressed: () {
             LangugeSheet.up(context);
          },
          icon: const Icon(Icons.language_sharp),
          iconSize: 30,
        ),
        GetBuilder<DarkLightModeController>(
          builder: (controller) {
            return IconButton(
              onPressed: () {
                controller.modeToggle();
              },
              icon: controller.themeModeIcon,
              iconSize: 30,
            );
          },
        ),
         GetBuilder<AuthentificationController>(
          builder: (authController) {
            if (FirebaseAuth.instance.currentUser != null) {
              return IconButton(
                onPressed: () {
                  authController.signOut(context);
                },
                icon: Icon(Icons.logout), // Add logout icon for web
                iconSize: 30,
              );
            } else {
              return SizedBox(); // Hide the icon if not logged in
            }
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
