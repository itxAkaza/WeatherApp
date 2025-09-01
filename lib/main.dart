import 'package:flutter/material.dart';
import 'package:weather/WeatherAppScreen/weather_HomeScreen.dart';

import 'Screen/Home_Screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          fontFamily: "Inter"

      ),
      home:WeatherHomescreen() ,
    );
  }
}

