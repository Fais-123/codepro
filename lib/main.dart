import 'package:flutter/material.dart';
import 'package:flutter_application_2/Screens/DetailScreen.dart';
import 'package:flutter_application_2/Screens/SplashScreen.dart';
import 'package:flutter_application_2/Screens/SplashScreen1.dart';
import 'package:flutter_application_2/Screens/SplashScreen2.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() {
    return MyApp();
  }
}

class MyApp extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Project",
        theme: ThemeData(scaffoldBackgroundColor: Colors.white),
        home: DetailScreen());
  }
}
