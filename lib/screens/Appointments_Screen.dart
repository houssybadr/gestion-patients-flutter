import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';

class AppointmentsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Appointments'),
      ),
      body: Center(
        child: Text(
          'Appointments Page',
          style: TextStyle(fontSize: 20.0),
        ),
      ),
      bottomNavigationBar: const ButtomNavBar(),
    );
  }
}
