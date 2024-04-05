import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';

import '../Widgets/app_bar.dart';
import '../Widgets/side_menu.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
   Widget build(BuildContext context) {
    return const  Scaffold(
      appBar: CustomAppBar(
        title: "Badr",
        image: "images/badr.jpg",
      ),
      drawer: SideMenu( 
        image: "images/badr.jpg", 
        name: "Badr houssy"
      ),
      body: Center(
        
        child: Text(
          'Appointments Page',
          style: TextStyle(fontSize: 20.0),
        ),
      ),
      bottomNavigationBar: ButtomNavBar(),
    );
  }
}
