import 'package:flutter/material.dart';

class Button extends StatelessWidget{

  final String text;
  final Color color;
  final double height;
  final VoidCallback onTap;

  const Button({
    required this.onTap,
    required this.text, 
    required this.color, 
    required this.height, 
    Key? key,
  }
  ) : super(key: key);

  @override
  Widget build(BuildContext context,) {
    return ElevatedButton(
    onPressed: onTap,
    style: ButtonStyle(
      backgroundColor: MaterialStateProperty.all<Color>(color),
      shape: MaterialStateProperty.all<OutlinedBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      minimumSize: MaterialStateProperty.all<Size>(
        Size(double.infinity, height),
      ),
    ),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
  }
}