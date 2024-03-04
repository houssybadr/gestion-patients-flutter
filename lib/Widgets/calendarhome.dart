import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CalendarHome extends StatelessWidget{
  final DateTime _date = DateTime.now();

  final List<String> months = [
    "Jan".tr,
    "Feb".tr,
    "Mar".tr,
    "Apr".tr,
    "May".tr,
    "Jun".tr,
    "Jul".tr,
    "Aug".tr,
    "Sep".tr,
    "Oct".tr,
    "Nov".tr,
    "Dec".tr
  ];

  final List<String> days = [ 
    "Mon".tr,
    "Tue".tr,
    "Wed".tr,
    "Thu".tr,
    "Fri".tr,
    "Sat".tr,
    "Sun".tr,
  ]; 

  CalendarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                ),
                const SizedBox(width: 5),
                Text(
                  "${_date.day} ${months[_date.month-1]} ${_date.year}",
                )
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(10),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    spreadRadius: 2,
                  )
                ],
              ),
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(days.length, (index) {
                  final date = _date.add(Duration(days: index - _date.weekday + 1));
                  final iscurrentdate = date.day == _date.day ;
                  return Container(
                      decoration: BoxDecoration(
                        color: iscurrentdate ? Colors.deepPurple[300] : null, //testing if the current date is the indexed date
                        borderRadius: BorderRadius.circular(10),
                      ),
                      width: 40,
                      child: Column(
                        children: [
                          Text(
                            days[index],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            "${date.day}",
                          )
                        ],
                      ),
                  );  
                }),
              ),
            )
          ],
      );
  }
}