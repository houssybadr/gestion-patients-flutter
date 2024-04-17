import 'package:gestion_patients_flutter/models/enums/filtre.dart';
import 'package:gestion_patients_flutter/models/report.dart';

class Appointment {
  
  final DateTime _date;
  final Filtre _filtre;
  final Report _report;

  Appointment(
    this._date,
    this._filtre,
    this._report
  );

  DateTime get appdate => _date;
  Filtre get filtre => _filtre;
  Report get reports => _report;

}