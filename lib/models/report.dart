class Report {
  
  late String diagnisis;
  late String exams;
  late String reason;
  late String treatement;

  Report(
    {
      required this.diagnisis,
      required this.exams,
      required this.treatement,
      required this.reason
    }
  );

  Report.fromJson(Map<String,dynamic>? json):this(
    diagnisis: json?['Diagnostique'] as String,
    exams: json?['Examens'] as String,
    reason:json?['Motif'] as String,
    treatement: json?['Traitement'] as String,
  );

  Map<String,dynamic> toJson()=>{
    "Diagnostique":diagnisis,
    "Examens":exams,
    "Motif":reason,
    "Traitement":treatement,
  };
}