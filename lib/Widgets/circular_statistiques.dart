import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

// ignore: must_be_immutable
class CircularStatistique extends StatelessWidget {
  double percent = 0;
  Color? _color;
  late Color _backgroundColor;
  late Color _centerColor;
  CircularStatistique.normal({
    super.key,
    required this.percent,
  });
  CircularStatistique.red({
    super.key,
    required this.percent,
  }) {
    _centerColor = Colors.red.shade300;
    _backgroundColor = Colors.red.shade100;
    _color = Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      animation: true,
      animationDuration: 1100,
      radius: (MediaQuery.of(context).size.width /
                  MediaQuery.of(context).size.height) <
              1.63
          ? MediaQuery.of(context).size.width * .18
          : MediaQuery.of(context).size.width * .09,
      percent: percent,
      progressColor: _color ?? Theme.of(context).colorScheme.secondary,
      backgroundColor:
          _color == null ? Colors.deepPurple.shade100 : _backgroundColor,
      lineWidth: (MediaQuery.of(context).size.width /
                  MediaQuery.of(context).size.height) <
              1.63
          ? 16
          : 25,
      circularStrokeCap: CircularStrokeCap.round,
      center: Text(
        "${percent * 100}%",
        style: TextStyle(
            color: _color == null ? Colors.deepPurple.shade300 : _centerColor,
            fontWeight: FontWeight.w800,
            fontSize: 20),
      ),
    );
  }
}
