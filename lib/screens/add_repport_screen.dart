import "package:flutter/material.dart";
import "package:gestion_patients_flutter/Widgets/custom_text_area.dart";

class AddReportScreen extends StatelessWidget {
  const AddReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          Title(              color: Theme.of(context).colorScheme.onBackground, child: const Text("data")),
           const CustomTextArea(
            hint: 'enter your text here', 
            minimumLines: 2, 
            maximumLines: 4, 
            controller: null,
          )
        ],
      ),
    );
  }
  
}