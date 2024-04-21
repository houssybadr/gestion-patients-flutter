import 'package:gestion_patients_flutter/models/notiffication.dart';

class Person {
  final String _fname;
  final String _lname;
  final String _email;
  final String _password;
  final String _phoneNumber;
  final String _cin;

  //final List<Notiffication> _notiffications;

  const Person(
    this._fname, 
    this._lname,
    this._email,
    this._password,
    this._phoneNumber, 
    this._cin,
    //this._notiffications, 
  );

  String get fname => _fname;
  String get lname => _lname;
  String get email => _email;
  String get password => _password;
  //List<Notiffication> get notiffications => _notiffications; 
  String get cin => _cin;
  String get phoneNumber => _phoneNumber;

}