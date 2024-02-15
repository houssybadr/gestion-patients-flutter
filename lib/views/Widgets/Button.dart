import 'package:flutter/material.dart';

class Button extends StatelessWidget{

  final String text;
  final Color color;
  final double height;
  final double width;
  final double borderRadius;
  final VoidCallback onTap;
  final double fontSize;
  final Color fontColor;
  final FontStyle fontStyle;

  Button({
    required this.onTap,
    required this.text, 
    required this.color, 
    required this.height, 
    required this.width, 
    required this.borderRadius, 
    required this.fontSize, 
    required this.fontColor,
    required this.fontStyle,
    Key? key,
  }
  ) : super(key: key);

  @override
  Widget build(BuildContext context,) {
    return Ink(
      height: height,
      width: width,
      decoration: BoxDecoration(   
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 10,
            spreadRadius: 6,
            offset: Offset(0,0)
          )
        ],
        color: color,
      ),
      child: InkWell(
        onTap:onTap ,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: fontColor
            ),
          ),
        ),
      ),
    ) ;
  }
}