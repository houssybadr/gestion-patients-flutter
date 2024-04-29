import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppointmentCont extends StatelessWidget {
  final String title;
  final DateTime date;
  final String docName;
  final String image;

  const AppointmentCont(
      {required this.title,
      required this.date,
      required this.docName,
      required this.image,
      Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(
              title,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onBackground,
                fontWeight: FontWeight.w700,
                fontSize: 17
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(left:10.0),
              child: Row(
                children: [
                  const SizedBox(height: 30),
                  Text(
                    "${"30".tr} :",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onBackground,
                      fontWeight: FontWeight.w700
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    docName,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ],
              ),
            ),
            trailing: CircleAvatar(
              backgroundImage: AssetImage(image),
              radius: 25,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Divider(
              color: Theme.of(context).inputDecorationTheme.prefixIconColor,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    color:
                        Theme.of(context).inputDecorationTheme.prefixIconColor,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "${date.year}-${date.month}-${date.day}",
                    style: TextStyle(
                      color: Theme.of(context)
                          .inputDecorationTheme
                          .prefixIconColor,
                    ),
                  )
                ],
              ),
            ],
          ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }
}
