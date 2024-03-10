import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class ListTile2 extends StatelessWidget{

  final Color tileColor;
  final Color textColor;
  final Color? iconColor; 
  final Icon? icon;
  late String title;
  final VoidCallback onTap;

  ListTile2(
    {
    required this.tileColor,
    required this.textColor,
    this.iconColor,
    this.icon,
    required this.title,
    required this.onTap,
    super.key, 
    }
  );

  ListTile2.logout(
      {
      this.tileColor=Colors.redAccent,
      this.textColor=Colors.white,
      this.iconColor=Colors.white,
      this.icon=const Icon(Icons.logout_sharp),
      required this.onTap,
      super.key
      }
  ){title="42".tr;}

  @override
  Widget build(BuildContext context) {
    return ListTile(
              tileColor: tileColor,       
              title:Text(
                title,
                style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: textColor
                        ),
                    ),
              leading:icon,
              iconColor: iconColor,
              onTap: onTap,
            );
  }
}