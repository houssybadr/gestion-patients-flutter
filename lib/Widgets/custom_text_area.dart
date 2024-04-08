import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CustomTextArea extends StatelessWidget {

  final String? hint;
  final int? minimumLines;
  final int? maximumLines;
  final TextEditingController? controller;
  final Icon? icon;

  const CustomTextArea({
    super.key, 
    required this.hint,
    required this.minimumLines,
    required this.maximumLines,
    required this.controller, 
    this.icon
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
          controller: controller,
          maxLines: maximumLines,
          minLines: minimumLines,
          
          validator: (value){
              if(value==null||value.isEmpty)return "Ce champ est vide".tr;
              return null;
          },
          keyboardType: TextInputType.text,
          obscureText: false,
          style:  TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            filled: false,
            hintFadeDuration:const Duration(milliseconds: 350),
            hintText: hint,
            suffixIcon: icon,
          ),
        );
  }
}