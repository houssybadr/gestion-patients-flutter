import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gestion_patients_flutter/controllers/buttomNav_Controller.dart';

class ButtomNavBar extends StatelessWidget {
  const ButtomNavBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        // Check screen width
        if (constraints.maxWidth < 600) {
          // Mobile version
          return BottomNavigationBarWidget();
        } else {
          // Web version
          return NavigationRailWidget();
        }
      },
    );
  }
}

class BottomNavigationBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavBarController>(
      builder: (controller) {
        return Container(
          padding: EdgeInsets.zero,
          height: (MediaQuery.of(context).size.height * .07) > 60
              ? (MediaQuery.of(context).size.height * .08)
              : 60,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(controller.icons.length, (index) {
              return Expanded(
                child: InkWell(
                  onTap: () {
                    controller.updateIndex(index);
                    controller.navigateToPage(index);
                  },
                  splashColor: Colors.deepPurple.shade100,
                  highlightColor: Colors.transparent,
                  borderRadius:
                      const BorderRadius.all(Radius.elliptical(15, 50)),
                  splashFactory: InkRipple.splashFactory,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Icon(
                        controller.icons[index],
                        size: 32, // Adjust icon size
                        color: controller.selectedIndex == index
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context).colorScheme.onSecondary,
                      ),
                      Text(
                        controller.labels[index].tr,
                        style: TextStyle(
                          color: controller.selectedIndex == index
                              ? Theme.of(context).colorScheme.secondary
                              : Theme.of(context).colorScheme.onSecondary,
                          fontSize: 12.0,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}

class NavigationRailWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomNavBarController>(
      builder: (controller) {
        // Define the items for the NavigationRail
        final List<Widget> railDestinations = List.generate(
          controller.icons.length,
          (index) {
            return Container(
              padding: EdgeInsets.symmetric(vertical: 16), // Add space between icons
              child: InkWell(
                onTap: () {
                  controller.updateIndex(index);
                  controller.navigateToPage(index);
                },
                borderRadius: BorderRadius.circular(8),
                child: Row(
                  children: [
                    Icon(
                      controller.icons[index],
                      size: 32, // Adjust icon size
                      color: controller.selectedIndex == index
                          ? Theme.of(context).colorScheme.secondary
                          : Theme.of(context).colorScheme.onSecondary,
                    ),
                    SizedBox(width: 16), // Add space between icon and label
                    Text(
                      controller.labels[index].tr,
                      style: TextStyle(
                        color: controller.selectedIndex == index
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context).colorScheme.onSecondary,
                        fontSize: 16.0, // Increase font size for better visibility
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );

        return Scaffold(
          body: Center(
            child: Container(
              width: 190, // Adjust the width of the NavigationRail
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: railDestinations,
              ),
            ),
          ),
        );
      },
    );
  }
}
