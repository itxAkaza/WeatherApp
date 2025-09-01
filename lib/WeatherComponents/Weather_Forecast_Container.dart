import 'package:flutter/material.dart';

import '../Services/weatherServices.dart';


class WeatherForecastContainer extends StatelessWidget {
  final String date;
  final String mainIcon;
  final String maxTemp;
  final String minTemp;
  final String headerText;

   WeatherForecastContainer({super.key,
    required this.date,
    required this.mainIcon,
    required this.maxTemp,
    required this.minTemp,
    required this.headerText
  });


  weatherServices weratherService=weatherServices();



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6,vertical: 5),
      child: Container(
        height: 50,
        width: 350,
        decoration: BoxDecoration(
            color:Color(0xFF1A252F),
        ),
        child: Center(
          child: Row(

            children: [
              Text(weratherService.getDayName(date),
                style:
                TextStyle(
                    color: Color(0xffE6F0FA),
                    fontSize: 15),
              ),
              SizedBox(width: 3,),

              Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https:$mainIcon",),
                      fit: BoxFit.cover, // cover, contain, fill, etc.
                    ),
                  )
              ),
              SizedBox(width: 3,),
              Text("$headerText",
                style:
                TextStyle(
                    color: Color(0xffE6F0FA),
                    fontSize: 15),
              ),

              Spacer(),

              SizedBox(width: 2,),
              Text("$maxTemp°",
                style:
                TextStyle(
                    color: Color(0xffE6F0FA),
                    fontSize: 15),
              ),
              SizedBox(width: 8,),
              Text("$minTemp°",
                style:
                TextStyle(
                    color: Color(0xffE6F0FA),
                    fontSize: 15),
              ),



            ],
          ),
        ),
      ),
    );
  }
}
