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
          margin: EdgeInsets.zero,
          height: (MediaQuery.of(context).size.height * .07)>60?(MediaQuery.of(context).size.height * .08):60,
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
                  borderRadius: const BorderRadius.all(Radius.elliptical(15, 50)),
                  splashFactory:InkRipple.splashFactory,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.max
                    ,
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
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
