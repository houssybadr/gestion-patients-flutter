import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';
import 'package:gestion_patients_flutter/Widgets/notification_list_tile.dart';
//import 'package:flutter_slidable/flutter_slidable.dart';

//import '../Widgets/notification_list_tile.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title:const Text(
          'Notifications',
          ),
      ),
      body:ListView.builder(
        itemCount: 10,
        itemBuilder: (BuildContext context, int index) {
          return  Slidable(
            endActionPane: ActionPane(
              motion:const StretchMotion(),
              children: [
                SlidableAction(
                  onPressed: (context) {},
                  backgroundColor: Colors.red,
                  label: "Delete",
                  icon: Icons.delete_rounded,
                )
              ],
              ),
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                 
                )
              ),
              child:const NotificationListTile(
                image: 'images/image1.png', 
                title: "Notification Title", 
                text: "Don't miss your surgery tommorow",
              ),
            )
          );
        },
      ),
      bottomNavigationBar: const ButtomNavBar(),
    );
  }
}


