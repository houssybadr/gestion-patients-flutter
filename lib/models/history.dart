import 'package:gestion_patients_flutter/models/files.dart';

class History {
  
  final List<Files> _files;

  History(
    this._files
  );

  List<Files> get files => _files;
}