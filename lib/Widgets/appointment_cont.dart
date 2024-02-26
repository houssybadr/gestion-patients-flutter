import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppointmentCont extends StatelessWidget {

  final String title;
  final DateTime date;
  final String docName;
  final String docImage;
  final String image;

  const AppointmentCont({
    required this.title,
    required this.date,
    required this.docName,
    required this.image,
    required this.docImage,
    Key? key
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
              subtitle: Row(
                children: [
                  const SizedBox(height: 30),
                  CircleAvatar(
                    backgroundImage: AssetImage(docImage),
                    radius: 10,
                  ),
                  const SizedBox(width : 10),
                  Text(
                    "dr. $docName",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondary,
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        color: Theme.of(context).inputDecorationTheme.prefixIconColor,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        formatdate(),
                        style: TextStyle(
                          color: Theme.of(context).inputDecorationTheme.prefixIconColor,
                        ),
                      )
                    ],
                  ),
                ],
              ),
              trailing: CircleAvatar(
                backgroundImage: AssetImage(image),
                radius: 25,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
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
                      color: Theme.of(context).inputDecorationTheme.prefixIconColor,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      DateFormat('yyyy-MM-dd').format(date),
                      style: TextStyle(
                        color: Theme.of(context).inputDecorationTheme.prefixIconColor,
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

  String formatdate(){
    return "${date.day}-${date.month}-${date.year}";
  }

}