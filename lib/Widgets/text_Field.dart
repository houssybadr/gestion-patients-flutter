import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/custom_text_field_contoller.dart';
import 'package:gestion_patients_flutter/util/Input_validation.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget  {

  final InputValidation inputValidation=InputValidation();
  final TextEditingController? controller;
  final Color textColor;
  TextInputType? keyboardType;
  late bool? obscureText;
  String? hintText;
  Icon? prefixIcon;
  Icon? suffixIcon;
  final CustomFieldType? type;
  
  CustomTextField.nom({
    Key? key,
    required this.controller,
    this.keyboardType,
    this.obscureText ,
    this.hintText ,
    this.prefixIcon ,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.lastName,
  }) : super(key: key);

    CustomTextField.prenom({
    Key? key,
    required this.controller,
    this.keyboardType,
    this.obscureText ,
    this.hintText ,
    this.prefixIcon ,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.firstName,
  }) : super(key: key);

  CustomTextField.cin({
    Key? key,
    required this.controller,
    this.keyboardType,
    this.obscureText ,
    this.hintText ,
    this.prefixIcon ,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.cin,
  }) : super(key: key);

  CustomTextField.email({
    Key? key,
    required this.controller,
    this.keyboardType,
    this.obscureText ,
    this.hintText ,
    this.prefixIcon ,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.email,
  }) : super(key: key);

  CustomTextField.number({
    Key? key,
    required this.controller,
    this.keyboardType ,
    this.obscureText,
    this.hintText ,
    this.prefixIcon ,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.number,
  }) : super(key: key);

  CustomTextField.password({
    Key? key,
    required this.controller,
    this.keyboardType,
    this.obscureText ,
    this.hintText ,
    this.prefixIcon,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.password,
  }) : super(key: key);

   CustomTextField.comfirmPassword({
    Key? key,
    required this.controller,
    this.keyboardType,
    this.obscureText ,
    this.hintText ,
    this.prefixIcon,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.cofirmPassword,
  }) : super(key: key);

  CustomTextField.phone({
    Key? key,
    required this.controller,
    this.keyboardType ,
    this.obscureText,
    this.hintText ,
    this.prefixIcon ,
    this.suffixIcon,
    required this.textColor,
    this.type = CustomFieldType.phone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case CustomFieldType.firstName:
        return TextFormField(
          validator: (value) {
                if (value==null||value.isEmpty) {
                  return "Ce champ est vide".tr;
                } 
                return InputValidation.isValidFirstName(value);
                },
          controller: controller,
          keyboardType: TextInputType.text,
          obscureText: false,
          style: const TextStyle(
            color: Colors.white70,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
            filled: false,
            labelText:  "Prenom".tr,
            labelStyle: const TextStyle(
              fontSize: 14.0,
              color: Colors.grey,
            ),
            prefixIcon:const Icon(Icons.account_box_sharp),
            
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.deepPurple,
                width: 2.0,
              ),
            ),
          ),
        );  
      case CustomFieldType.lastName:
        return TextFormField(
          validator: (value) {
                if (value==null||value.isEmpty) {
                  return "Ce champ est vide".tr;
                } 
                return InputValidation.isValidLastName(value);
                },
          controller: controller,
          keyboardType: TextInputType.text,
          obscureText: false,
          style: const TextStyle(
            color: Colors.white70,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
            filled: false,
            labelText:  "Nom".tr,
            labelStyle: const TextStyle(
              fontSize: 14.0,
              color: Colors.grey,
            ),
            prefixIcon:const Icon(Icons.account_box_sharp),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.deepPurple,
                width: 2.0,
              ),
            ),
          ),
        );  
      case CustomFieldType.cin:
        return TextFormField(
          validator: (value) {
                if (value==null||value.isEmpty) {
                  return "Ce champ est vide".tr;
                } 
                return InputValidation.isValidCin(value);
                },
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: const TextStyle(
            color: Colors.white70,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
            filled: false,
            labelText:  "entrez votre cin".tr,
            labelStyle: const TextStyle(
              fontSize: 14.0,
              color: Colors.grey,
            ),
            prefixIcon: prefixIcon,
            
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.deepPurple,
                width: 2.0,
              ),
            ),
          ),
        );  
      //------------------------------ 
      case CustomFieldType.number:
        return TextFormField(
          validator: (value) {
                if (value==null||value.isEmpty) {
                  return "Ce champ est vide".tr;
                } 
                return null;
                },
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: const TextStyle(
            color: Colors.white70,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
            filled: false,
            labelText:  "entrez votre numéro".tr,
            labelStyle: const TextStyle(
              fontSize: 14.0,
              color: Colors.grey,
            ),
            prefixIcon: prefixIcon,
            
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.deepPurple,
                width: 2.0,
              ),
            ),
          ),
        );
      //------------------------------ 
      case CustomFieldType.email:
       
         return TextFormField(
          validator: (value) {
                if (value==null||value.isEmpty) {
                  return "Ce champ est vide".tr;
                } 
                return InputValidation.isValidEmail(value);
                },
          controller: controller,
          keyboardType:  TextInputType.emailAddress,
          obscureText: false,
          style: const TextStyle(
            color: Colors.white70,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
            filled: false,
            labelText:  "Email".tr,
            labelStyle: const TextStyle(
              fontSize: 14.0,
              color: Colors.grey,
            ),
            prefixIcon: const Icon(Icons.email_sharp),
            
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.deepPurple,
                width: 2.0,
              ),
            ),
          ),
        );

      //------------------------------ 
      case CustomFieldType.password:
      
        return GetBuilder<TextFieldController>(
        builder: (textFieldController) {
          return TextFormField(
              validator: (value) {
                if (value==null||value.isEmpty) {
                  return "Ce champ est vide".tr;
                } 
                return InputValidation.isValidPassword(value);
                },

            controller: controller,
            keyboardType: TextInputType.multiline,
            obscureText: textFieldController.obscureText,
            style: const TextStyle(
              color: Colors.white70,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
              filled: false,
              labelText: "Mote de passe".tr,
              labelStyle: const TextStyle(
                fontSize: 14.0,
                color: Colors.grey,
              ),
              prefixIcon: const Icon(Icons.lock_sharp),
              suffixIcon: IconButton(
                onPressed: textFieldController.toggle,
                icon: textFieldController.switchVisibilityIcon(),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Colors.deepPurple,
                  width: 2.0,
                ),
              ),
            ),
          );
        },
      );

      //------------------------------         
      case CustomFieldType.text:
        return TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: const TextStyle(
            color: Colors.white70,
          ),
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
            filled: false,
            labelText:  hintText,
            labelStyle: const TextStyle(
              fontSize: 14.0,
              color: Colors.grey,
            ),
            prefixIcon: prefixIcon,
            
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Colors.deepPurple,
                width: 2.0,
              ),
            ),
          ),
        );

      //------------------------------ 
      case CustomFieldType.phone:
        return  TextFormField(
            validator: (value) {
                  if (value==null||value.isEmpty) {
                    return "Ce champ est vide".tr;
                  } 
                  return InputValidation.isValidPhoneNumber(value);
                  },
            controller: controller,
            keyboardType: TextInputType.number,
            obscureText: false,
            style: const TextStyle(
              color: Colors.white70,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
              filled: false,
              labelText:  "Numero".tr,
              labelStyle: const TextStyle(
                fontSize: 14.0,
                color: Colors.grey,
              ),
              prefixIcon:const Icon(Icons.phone),
              
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Colors.deepPurple,
                  width: 2.0,
                ),
              ),
            ),
          );
      default :
        return GetBuilder<TextFieldController>(
        builder: (textFieldController) {
          return TextFormField(
              validator: (value) {
                if (value==null||value.isEmpty) {
                  return "Ce champ est vide".tr;
                } 
                return InputValidation.isValidPassword(value);
                },
            controller: controller,
            keyboardType: TextInputType.multiline,
            obscureText: true,
            style: const TextStyle(
              color: Colors.white70,
            ),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 10,),
              filled: false,
              labelText: "Mote de passe".tr,
              labelStyle: const TextStyle(
                fontSize: 14.0,
                color: Colors.grey,
              ),
              prefixIcon: const Icon(Icons.lock_sharp),
             
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Colors.deepPurple,
                  width: 2.0,
                ),
              ),
            ),
          );
        },
      );
    }
  }
}

enum CustomFieldType {
  email,
  phone,
  password,
  cofirmPassword,
  text,
  cin,
  firstName,
  lastName,
  number
}
