import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Widgets/appointment_cont.dart';
import '../Widgets/circular_statistiques.dart';
import '../controllers/apoitment_history_screen_controller.dart';

class AppointementsHistoryScreen extends StatelessWidget {
  const AppointementsHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            backgroundColor: Theme.of(context).colorScheme.background,
            pinned: true,
            floating: false,
            expandedHeight: (MediaQuery.of(context).size.width / MediaQuery.of(context).size.height) < 1.63
                ? (MediaQuery.of(context).size.width * 0.19 * 2) + 70
                : (MediaQuery.of(context).size.width * 0.09 * 2) + 70,
            flexibleSpace: FlexibleSpaceBar(
              title:(Get.find<AppoitmentHistoryScreenController>().type==Type.attended)
               ?Text(
                'Attended appointements',
                style: TextStyle(fontSize: 15,
                fontWeight: FontWeight.w900,
                color: Colors.deepPurple.shade200),
              )
              :Text(
                'Cancelled appointements',
                style: TextStyle(fontSize: 15,
                fontWeight: FontWeight.w900,
                color: Colors.red.shade200),
              ),
              background: (Get.find<AppoitmentHistoryScreenController>().type==Type.attended)
              ?Hero(
                tag: 'atended-appoitements',
                child: GestureDetector(
                  child: CircularStatistique.normal(
                    percent: 0.7,
                  ),
                ),
              )
              :Hero(
                tag: 'canceled-appoitement',
                child: GestureDetector(
                  onTap: () {
                    Get.find<AppoitmentHistoryScreenController>().attendedAppoitments();
                        
                    Get.to(
                      ()=>const AppointementsHistoryScreen(),
                      transition: Transition.downToUp,
                      duration:const Duration(milliseconds: 600), 
                    );
                  },
                  child: Padding(
                    padding:const EdgeInsets.only(bottom: 8),
                    child: CircularStatistique.red(
                      percent: 0.3
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (BuildContext context, int index) {
                  return Padding(
                    padding: EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.02,
                      right: MediaQuery.of(context).size.height * 0.02,
                      bottom: 10
                    ),
                    child: AppointmentCont(
                      title: "Surgery",
                      date: DateTime.now(),
                      docName: "Imad Skalo",
                      image: "images/surgery.png",
                      docImage: "images/badr.jpg",
                    ),
                  );
                },
                childCount: 20 
              ),
            ),
          ),
        ],
      ),
    );
  }
}
