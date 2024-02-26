import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';
import 'package:get/get.dart';

class ButtomNavBar extends StatelessWidget {
  final BottomNavBarController controller;

  ButtomNavBar(this.controller);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      child: Container(
         decoration:const BoxDecoration(
        color: Colors.white, // Set background color of the container
        borderRadius: BorderRadius.only( // Apply border radius to the container
          topLeft: Radius.circular(20.0),
          topRight: Radius.circular(20.0),
        ),
       
      ),
        height: 10.0, // Adjust the height as per your requirement
        child: Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(controller.icons.length, (index) {
            return GestureDetector(
              onTap: () {
                controller.updateIndex(index); // Update the selected index
                // controller.navigateToScreen(index); // hadi method d navigation 
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    controller.icons[index],
                    color: controller.selectedIndex.value == index
                        ? Colors.purple
                        : Colors.black,
                  ),
                  Text(
                    controller.labels[index],
                    style: TextStyle(
                      color: controller.selectedIndex.value == index
                          ? Colors.purple
                          : Colors.black,
                      fontSize: 15.0, // Adjust the font size as per your requirement
                    ),
                  ),
                ],
              ),
            );
          }),
        )),
      ),
    );
  }
}