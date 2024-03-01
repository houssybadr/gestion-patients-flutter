import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/Widgets/Buttom_Nav.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('History'),
      ),
      body: Center(
        child: Text(
          'History Page',
          style: TextStyle(fontSize: 20.0),
        ),
      ),
      bottomNavigationBar: const ButtomNavBar(),
    );
  }
}
