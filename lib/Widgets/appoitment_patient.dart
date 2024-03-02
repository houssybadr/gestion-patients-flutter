import 'package:flutter/material.dart';

class PatientAppointement extends StatelessWidget {
  final String title;
  final DateTime date;
  final String docName;
  final String docImage;
  final String image;

  const PatientAppointement({
    required this.title,
    required this.date,
    required this.docName,
    required this.image,
    required this.docImage,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(image),
                    radius: 25,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Docteur :",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 7),
                        Text(
                          "Date :",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('dr .$docName'),
                        const SizedBox(height: 7),
                        Text(formatDate()),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              PopupMenuButton<String>(
                 shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15), // Personnalisez le rayon ici
                ),
                padding: EdgeInsets.zero,
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem(
                    value: 'Modifier',
                    child: Row(
                      children: [
                        const Text('Modifier '),
                        Expanded(child: Container()),
                        const Icon(Icons.edit),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'Annuler',
                    child: Row(
                      children: [
                        const Text(
                          'Annuler ',
                          style: TextStyle(color: Colors.red),
                        ),
                        Expanded(child: Container()),
                        const Icon(Icons.delete_rounded,color: Colors.red,),
                      ],
                    ),
                  ),
                ],
                onSelected: (String value) {
                  switch (value) {
                    case 'Supprimer':
                      break;
                    case 'Modifier':
                      break;
                  }
                },
              ),
              Expanded(child: Container()),
              GestureDetector(
                child: const Row(
                  children: [Text('File'), Icon(Icons.navigate_next_rounded)],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  String formatDate() {
    return "${date.year}-${date.month<10?"0${date.month}":'${date.month}'}-${date.day<10?"0${date.day}":'${date.day}'}";
  }
}
