import 'package:flutter/material.dart';

class ListTile2 extends StatelessWidget{

  final Color tileColor;
  final Color textColor;
  final Color iconColor; 
  final Icon icon;
  final String title;
  final VoidCallback onTap;

  const ListTile2(
    {
    required this.tileColor,
    required this.textColor,
    required this.iconColor,
    required this.icon,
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
      this.title="LOGOUT",      
      required this.onTap,
      super.key
      }
  );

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