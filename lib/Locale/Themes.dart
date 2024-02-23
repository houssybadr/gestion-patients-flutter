import 'package:flutter/material.dart';

class Themes{

  static ThemeData lightMode=ThemeData.light().copyWith(
    colorScheme: ColorScheme.light(
      brightness: Brightness.light,
      primary: Colors.white , 
      onPrimary: Colors.grey[800] as Color,
      secondary: Colors.white70 , 
      onSecondary: Colors.grey[600] as Color, 
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.grey,),
      titleTextStyle: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.grey),
    ),

    listTileTheme:const ListTileThemeData(
      tileColor: Colors.transparent, 
      textColor: Colors.grey,
      iconColor:  Color.fromARGB(255, 168, 168, 168),
    ),

    inputDecorationTheme: InputDecorationTheme(
      
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.0,
        ),
      ),
      
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.deepPurple,
          width: 2.0,
        ),        
      ),

      enabledBorder: OutlineInputBorder(
        borderSide:const BorderSide(color:Colors.grey ),
        borderRadius: BorderRadius.circular(10),
      ),

      labelStyle: const TextStyle(
        fontSize: 16.0,
        color: Colors.grey,
      ),

      floatingLabelStyle: const TextStyle(
        fontSize: 16.0,
        color: Colors.grey,
      ),
      errorBorder:  OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.0,
        ),
      ),

      errorStyle:const TextStyle(
        color: Colors.red
      ),

      focusedErrorBorder:OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.0,
        ),
      ),
      prefixIconColor: Colors.grey,
      suffixIconColor: Colors.grey,
      filled: false,
      contentPadding:const EdgeInsets.all(10),
      
    ),
  
  );

  //----Dark Mode
  static ThemeData darkMode=ThemeData.dark().copyWith(
    
    colorScheme: ColorScheme.dark(
      brightness: Brightness.dark,
      primary: Colors.grey[900] as Color, 
      onPrimary: Colors.white70,
      secondary: Colors.deepPurple, 
      onSecondary: Colors.grey[400] as Color, 
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.grey,),
      titleTextStyle: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.grey),
    ),

    listTileTheme:const ListTileThemeData(
      tileColor: Colors.transparent, 
      textColor: Colors.grey,
      iconColor:  Color.fromARGB(255, 168, 168, 168),
    ),

    inputDecorationTheme: InputDecorationTheme(
      
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.grey,
          width: 1.0,
        ),
      ),
      
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.deepPurple,
          width: 2.0,
        ),        
      ),

      enabledBorder: OutlineInputBorder(
        borderSide:const BorderSide(color:Colors.grey ),
        borderRadius: BorderRadius.circular(10),
      ),

      labelStyle: const TextStyle(
        fontSize: 16.0,
        color: Colors.grey,
      ),

      floatingLabelStyle: const TextStyle(
        fontSize: 16.0,
        color: Colors.grey,
      ),
      errorBorder:  OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.0,
        ),
      ),

      errorStyle:const TextStyle(
        color: Colors.red
      ),

      focusedErrorBorder:OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1.0,
        ),
      ),
      prefixIconColor: Colors.grey,
      suffixIconColor: Colors.grey,
      filled: false,
      contentPadding:const EdgeInsets.all(10),
      
    ),
  );

  
}