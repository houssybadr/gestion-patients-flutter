import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';
import 'package:get/get.dart';

class ButtomNavBar extends StatelessWidget {

  const ButtomNavBar(
    {Key? key}
    ) : super(key: key);

  @override
  Widget build(BuildContext context) {
    BottomNavBarController controller = Get.find<BottomNavBarController>();
    return Container(
      /*decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary, // Set background color of the container
        borderRadius: const BorderRadius.only( // Apply border radius to the container
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),*/
      height: MediaQuery.of(context).size.height * .06, // Adjust the height as per your requirement
      child: Obx(() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(controller.icons.length, (index) {
          return GestureDetector(
            onTap: () {
              controller.updateIndex(index);
            },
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
                  controller.labels[index],
                  style: TextStyle(
                    color: controller.selectedIndex.value == index
                        ? Theme.of(context).colorScheme.secondary
                        : Theme.of(context).colorScheme.onSecondary,
                    fontSize: 12.0, // Adjust the font size as per your requirement
                  ),
                ),
              ],
            ),
          );
        }),
      )),
    );
  }
}