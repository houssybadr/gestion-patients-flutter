import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gestion_patients_flutter/Widgets/Button.dart';
import 'package:get/get.dart';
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
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onLongPress: () {
          showDialog(
            context: context, 
            builder: (context){
              
              return Center(
                
                child: Padding(
                   padding:  EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.height * 0.06,
                  ),
                  child: Container(
                    height: 200,
                    padding:const EdgeInsets.only(
                      top: 10,
                      bottom: 0,
                      left: 10,
                      right: 7
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(20)
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center ,
                        children: 
                        [
                          Text(
                            "20".tr,
                            style:const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                          const SizedBox(height: 20,),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: 
                            [
                              /*MaterialButton(
                              child: Text('oui'.tr),
                              onPressed: (){
                                print('oui');
                                Navigator.pop(context);
                              }
                            ),*/
                            Button(onTap: (){}, text: "21".tr, height: 40),
                            
                         
                            MaterialButton(
                              child: Text(
                               "22".tr,
                                style: TextStyle(fontWeight: FontWeight.w500,)),
                              height: 40,
                              color: const Color.fromARGB(60, 245, 245, 245),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10), // Adjust the radius as needed
                              ),
                              onPressed: (){
                                Navigator.pop(context);
                              }  
                            )
                          ],
                          )
                        ],
                      ),
                  ),
                ),
              );
            }
          );
      },
      child: Ink(
        padding:const EdgeInsets.symmetric(
          vertical: 5
        ),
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
                    ),
                  ],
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
        ),
    );
  }
    String formatdate(){
    return "${date.year}-${date.month}-${date.day}";
  }
}