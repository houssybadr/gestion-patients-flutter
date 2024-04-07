import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HistoryScreen extends GetView {
  const HistoryScreen({super.key});

  @override
   Widget build(BuildContext context) {
    return const  Scaffold(
      
      body: Center(
        
        child: Text(
          'Appointments Page',
          style: TextStyle(fontSize: 20.0),
        ),
      ),
     
    );
  }
}
