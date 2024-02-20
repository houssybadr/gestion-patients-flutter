import 'package:get/get.dart';
import 'package:flutter/material.dart';


class TextFieldController extends GetxController{

  //**** Password Visibility *************************************************************************************************************
  bool _obscureText=true;

  void toggle(){
    _obscureText=!obscureText;
    update();
  }

  bool get obscureText =>_obscureText;

  Icon switchVisibilityIcon(){
    return _obscureText? const Icon(Icons.visibility_off):const Icon(Icons.visibility);
  } 

  
}