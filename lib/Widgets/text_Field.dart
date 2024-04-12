import 'package:flutter/material.dart';
import 'package:gestion_patients_flutter/controllers/add_appointment_controller.dart';
import 'package:gestion_patients_flutter/controllers/custom_text_field_contoller.dart';
import 'package:gestion_patients_flutter/util/Input_validation.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  final InputValidation inputValidation = InputValidation();
  final TextEditingController controller;
  final CustomFieldType? type;

  CustomTextField.nom({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.lastName,
  }) : super(key: key);

  CustomTextField.prenom({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.firstName,
  }) : super(key: key);

  CustomTextField.cin({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.cin,
  }) : super(key: key);

  CustomTextField.email({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.email,
  }) : super(key: key);

  CustomTextField.number({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.number,
  }) : super(key: key);

  CustomTextField.password({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.password,
  }) : super(key: key);

  CustomTextField.comfirmPassword({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.cofirmPassword,
  }) : super(key: key);

  CustomTextField.phone({
    Key? key,
    required this.controller,
    this.type = CustomFieldType.phone,
  }) : super(key: key);

  CustomTextField.date(
      {Key? key, required this.controller, this.type = CustomFieldType.date})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case CustomFieldType.firstName:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidFirstName(value);
          },
          controller: controller,
          keyboardType: TextInputType.text,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            labelText: "Prenom".tr,
            prefixIcon: const Icon(Icons.account_box_sharp),
          ),
        );
      case CustomFieldType.lastName:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidLastName(value);
          },
          controller: controller,
          keyboardType: TextInputType.text,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            labelText: "Nom".tr,
            prefixIcon: const Icon(Icons.account_box_sharp),
          ),
        );
      case CustomFieldType.cin:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidCin(value);
          },
          controller: controller,
          keyboardType: TextInputType.multiline,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            labelText: "entrez votre cin".tr,
            prefixIcon: const Icon(Icons.perm_identity_outlined),
          ),
        );
      //------------------------------
      case CustomFieldType.number:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return null;
          },
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            filled: false,
            labelText: "entrez votre numéro".tr,
            prefixIcon: const Icon(Icons.numbers),
          ),
        );
      //------------------------------
      case CustomFieldType.email:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidEmail(value);
          },
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          controller: controller,
          keyboardType: TextInputType.emailAddress,
          obscureText: false,
          decoration: InputDecoration(
            labelText: "Email".tr,
            prefixIcon: const Icon(Icons.email_sharp),
          ),
        );

      //------------------------------
      case CustomFieldType.password:
        return GetBuilder<CustomTextFieldController>(
          builder: (CustomTextFieldController) {
            return TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Ce champ est vide".tr;
                }
                return InputValidation.isValidPassword(value);
              },
              controller: controller,
              keyboardType: TextInputType.multiline,
              obscureText: CustomTextFieldController.obscureText,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              decoration: InputDecoration(
                labelText: "Mote de passe".tr,
                prefixIcon: const Icon(Icons.lock_sharp),
                suffixIcon: IconButton(
                  onPressed: CustomTextFieldController.toggle,
                  icon: CustomTextFieldController.switchVisibilityIcon(),
                ),
              ),
            );
          },
        );
      //------------------------------
      case CustomFieldType.date:
        return GetBuilder<AddAppointementController>(
          builder: (textfieldcont) {
            return TextFormField(
              readOnly: true,
              controller: controller,
              obscureText: false,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              decoration: InputDecoration(
                  labelText: "Appointment date".tr,
                  prefixIcon: const Icon(Icons.calendar_month_sharp)),
              onTap: () {
                textfieldcont.choosedatefromcalendar(context, controller);
              },
            );
          },
        );

      //------------------------------
      case CustomFieldType.text:
        return TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: const InputDecoration(
            filled: false,
          ),
        );

      //------------------------------
      case CustomFieldType.phone:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidPhoneNumber(value);
          },
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            filled: false,
            labelText: "Numero".tr,
            prefixIcon: const Icon(Icons.phone),
          ),
        );
      default:
        return GetBuilder<CustomTextFieldController>(
          builder: (CustomTextFieldController) {
            return TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Ce champ est vide".tr;
                }
                return InputValidation.isValidPassword(value);
              },
              controller: controller,
              keyboardType: TextInputType.multiline,
              obscureText: true,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              decoration: InputDecoration(
                filled: false,
                labelText: "Mote de passe".tr,
                prefixIcon: const Icon(Icons.lock_sharp),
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
  number,
  date
}
