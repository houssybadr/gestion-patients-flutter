class Patient {
  final int id;
  final String fname;
  final String lname;
  final Sexe sexe;

  const Patient({
    required this.id,
    required this.fname,
    required this.lname,
    required this.sexe,
  });
}

enum Sexe { male, female }
