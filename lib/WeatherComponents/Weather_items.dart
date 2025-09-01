import 'package:flutter/material.dart';

class WeatherItems extends StatelessWidget {
  final String imagePath;
  final String value;
  final String name;


  const WeatherItems({super.key,
  required this.name,
    required this.value,
    required this.imagePath
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover, // cover, contain, fill, etc.
                ),
              )
          ),

          Text(value,
            style:
            TextStyle(
                color: Color(0xffE6F0FA),
                fontWeight: FontWeight.bold,
                fontSize: 15),
          ),

          Text(name,
            style:
            TextStyle(
                color: Color(0xffE6F0FA),
                fontSize: 15),
          ),
        ],
      ),
    );
  }
}
