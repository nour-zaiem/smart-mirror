import 'package:flutter/material.dart';

final ThemeData femaleTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.pink,
    secondary: Colors.purpleAccent,
  ),
  scaffoldBackgroundColor: Colors.pink[50],
  textTheme: TextTheme(
    headlineLarge: TextStyle(color: Colors.pink[900], fontSize: 24, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(color: Colors.pink[800], fontSize: 16),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.pinkAccent,
      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
  ),
);

final ThemeData maleTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.blueGrey,
    secondary: Colors.lightBlueAccent,
  ),
  scaffoldBackgroundColor: Colors.grey[200],
  textTheme: TextTheme(
    headlineLarge: TextStyle(color: Colors.blueGrey[900], fontSize: 24, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(color: Colors.blueGrey[800], fontSize: 16),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blueGrey,
      padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
      textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
  ),
);
