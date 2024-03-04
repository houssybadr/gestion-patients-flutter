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
                  "${months[DateTime.now().month-1]} ${DateTime.now().day},${DateTime.now().year}",
                  style:const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(15),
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
                      padding:const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 0
                      ),
                      decoration: BoxDecoration(
                        color: iscurrentdate ? Colors.deepPurple.shade100 : null, 
                        borderRadius: BorderRadius.circular(15),
                      ),
                      width: 45,
                      
                      child: Column(
                        children: [
                          Text(
                            days[DateTime.now().add(Duration(days: index)).weekday-1],
                            style:iscurrentdate?const TextStyle(color: Colors.black54):null,
                          ),
                          Divider(
                            color:iscurrentdate?Colors.black54:Theme.of(context).colorScheme.onPrimary,
                          ),
                          const SizedBox(height: 17),
                          Text(
                            "${date.day}",
                            style:iscurrentdate?const TextStyle(color: Colors.black54):null,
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