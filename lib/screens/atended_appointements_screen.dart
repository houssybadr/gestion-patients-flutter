import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../Widgets/appointment_cont.dart';
import '../Widgets/circular_statistiques.dart';

class AtendedAppointementsScreen extends StatelessWidget {
  const AtendedAppointementsScreen({Key? key}) : super(key: key);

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
              title: Text(
                'Attended appointements',
                style: TextStyle(fontSize: 15,fontWeight: FontWeight.w900,color: Colors.deepPurple.shade200),
              ),
              background: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Hero(
                  tag: 'atended-appoitements',
                  child: GestureDetector(
                    child: CircularStatistique.normal(
                      percent: 0.7,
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
