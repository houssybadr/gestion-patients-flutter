import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications'),
      ),
      body: Center(
        child: Text(
          'Notifications Page',
          style: TextStyle(fontSize: 20.0),
        ),
      ),
      bottomNavigationBar: const ButtomNavBar(),
    );
  }
}
