import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../screens/language_bottom_sheet.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget{

   final String? title;
   final Color color;
   final String? image;
   
  const CustomAppBar(
    { 
    Key? key,
    this.title, 
    required this.color, 
    this.image, 
    }
  );

  @override
  Widget build(BuildContext context,) {
    return AppBar(
      title: Text(title??'',style:const TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
      foregroundColor: Colors.grey,
      leading:image==null?null: Padding(
        
        padding:const EdgeInsets.all(9.0),
        child: Builder(builder: (context){
          return InkWell(
            onTap: (){Scaffold.of(context).openDrawer();},
            child: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 255, 255, 255),
              backgroundImage:  AssetImage(image??''),
              radius: 50,
            ),
          );}
        ),
      ),
      toolbarHeight: 60,
      backgroundColor: color,
      elevation: 0,
      actions: [
        IconButton(
          onPressed: (){LangugeSheet.up(context);},
          icon: const Icon(Icons.language_sharp),
                  iconSize: 30,
          color: Colors.grey,
        ),
        if(Get.currentRoute!='/ResetPassword' && Get.currentRoute!='/' && Get.currentRoute!='/LoginScreen'  &&  Get.currentRoute!='/SignUpScreen')
           IconButton(
          onPressed: (){},
          icon:const Icon(Icons.notifications),
          color: Colors.white,
        )
        
      ],
    );
  }
  
  @override
  Size get preferredSize => Size.fromHeight(60);
}