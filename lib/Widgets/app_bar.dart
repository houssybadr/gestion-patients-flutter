import 'package:flutter/material.dart';

class AppBar2 extends StatelessWidget implements PreferredSizeWidget{

   final String title;
   final Color color;
   final String image;
   final Icon icon;
   
  AppBar2(
    {
    Key? key,
    required this.title, 
    required this.color, 
    required this.image, 
    required this.icon,
    }
  );

  @override
  Widget build(BuildContext context,) {
    return AppBar(
      title: Text(title,style:const TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
      leading: Padding(
        padding:const EdgeInsets.all(9.0),
        child: Builder(builder: (context){
          return InkWell(
            onTap: (){Scaffold.of(context).openDrawer();},
            child: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 255, 255, 255),
              backgroundImage:  AssetImage(image),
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
          onPressed: (){},
          icon: icon,
          color: Colors.white,
        )
      ],
    );
  }
  
  @override
  Size get preferredSize => Size.fromHeight(60);
}