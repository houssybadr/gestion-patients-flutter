import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';

class ButtomNavBar extends StatelessWidget {
  const ButtomNavBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavBarController>(
      builder: (controller) {
        return Container(
          padding: EdgeInsets.zero,
          height: MediaQuery.of(context).size.height * .06,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(controller.icons.length, (index) {
              return InkWell(
                onTap: () {
                  controller.updateIndex(index);
                  controller.navigateToPage(index);
                },
                borderRadius: BorderRadius.circular(20), // Adjust as needed
                splashColor: Colors.transparent, // Remove splash effect
                highlightColor: Colors.transparent, // Remove highlight effect
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      controller.icons[index],
                      color: controller.selectedIndex.value == index
                          ? Theme.of(context).colorScheme.secondary
                          : Theme.of(context).colorScheme.onSecondary,
                    ),
                    Text(
                      controller.labels[index].tr,
                      style: TextStyle(
                        color: controller.selectedIndex.value == index
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context).colorScheme.onSecondary,
                        fontSize: 12.0,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
