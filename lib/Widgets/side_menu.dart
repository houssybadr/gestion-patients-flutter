import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/list_tile.dart';
import 'package:gestion_patients_flutter/screens/login_screen.dart';
import 'package:get/get.dart';

class SideMenu extends StatelessWidget{

  final String image;

  final String name;

  const SideMenu(
    {
    super.key, 
    required this.image, 
    required this.name
    }
  );
  
  @override
  Widget build(BuildContext context){
    return  Drawer(
      elevation: 0,
        width: 270,
        backgroundColor:Theme.of(context).colorScheme.primary ,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: 
            [
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              height: 225,
              child: InkWell(
                onTap: (){},
                child:DrawerHeader(
                 margin:const EdgeInsets.all(0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        backgroundImage:  AssetImage(image),
                        radius: 50,
                      ),
                      const SizedBox(height: 15,),
                      Text(
                        name,
                        style:const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                         
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
           
            ListTile2(
              title:"SCAN DOCUMENTS",
              icon:const Icon(Icons.adf_scanner_sharp),
              onTap: (){}, 
              textColor: Colors.grey,
              iconColor: const Color.fromARGB(255, 168, 168, 168),
              tileColor: Colors.transparent,
            ),
            const Divider(
              height: 0,
              color: Color.fromARGB(255, 214, 214, 214),

            ),

            ListTile2(
              title:"LANGAUGE",
              icon:const Icon(Icons.language_sharp),
              onTap: (){}, 
              tileColor: Colors.transparent, 
              textColor: Colors.grey,
              iconColor: const Color.fromARGB(255, 168, 168, 168),
            ),

            const Divider(
              height: 0,
              color: Color.fromARGB(255, 214, 214, 214),

            ),

            ListTile2(
              title:"SETTINGS",
              icon:const Icon(Icons.settings),
              onTap: (){}, 
              tileColor: Colors.transparent, 
              textColor: Colors.grey,
              iconColor: const Color.fromARGB(255, 168, 168, 168),
            ),

            const Divider(
              height: 0,
              color: Color.fromARGB(255, 214, 214, 214),
            ),

            Expanded(
              child: Container()
            ),

            ListTile2.logout(
              onTap: () {
                Get.offAll(const LoginScreen());
              },
            )

            ],
        ),
      );
  }
}