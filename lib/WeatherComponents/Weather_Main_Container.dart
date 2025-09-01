import 'package:flutter/material.dart';

import 'Weather_items.dart';

class WeatherMainContainer extends StatelessWidget {
  final String mainImage;
  final String headerText;
  final String mainTemp;
  final String hTemp;
  final String lTemp;
  final String rainValue;
  final String windValue;
  final String humidityValue;
  final int type;




  const WeatherMainContainer({super.key,
    required this.mainImage,
    required this.headerText,
    required this.mainTemp,
     this.hTemp="2.2",
     this.lTemp="3.3",
    required this.rainValue,
    required this.windValue,
    required this.humidityValue,
     this.type=1

  });

  @override
  Widget build(BuildContext context) {
    return  type==0
        ?  Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        height: 420,
        width: 335,
        decoration: BoxDecoration(
            color: Color(0xff2C3E50),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: Colors.white24,
                width: 0.8
            )
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Container(
                  height: 140,
                  width: 150,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https:$mainImage",),
                      fit: BoxFit.cover, // cover, contain, fill, etc.
                    ),
                  )
              ),


            ),
            SizedBox(height: 8,),
            Text(headerText,
              style:
              TextStyle(
                  color: Color(0xffE6F0FA),
                  fontWeight: FontWeight.bold,
                  fontSize: 23),
            ),
            SizedBox(height: 4,),
            Text("$mainTemp °C",
              style:
              TextStyle(
                  color: Color(0xffE6F0FA),
                  fontWeight: FontWeight.bold,
                  fontSize: 28),
            ),
            SizedBox(height: 4,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("H:$hTemp ",
                  style:
                  TextStyle(
                      color: Color(0xffE6F0FA),
                      fontSize: 15),
                ),
                SizedBox(width: 8,),
                Text("L:$lTemp ",
                  style:
                  TextStyle(
                      color: Color(0xffE6F0FA),
                      fontSize: 15),
                ),


              ],
            ),
            SizedBox(height: 35,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                WeatherItems(
                    name: "Rain",
                    value: "$rainValue%",
                    imagePath: "assets/umbrella.png"
                ),
                WeatherItems(
                    name: "Wind Speed",
                    value: "$windValue km/h",
                    imagePath: "assets/wind.png"
                ),
                WeatherItems(
                    name: "Humidity",
                    value: "$humidityValue%",
                    imagePath: "assets/humidity.png"
                )
              ],
            )
          ],
        ),
      ),
    )
        :
        Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        height: 320,
        width: 340,
        decoration: BoxDecoration(
            color: Color(0xff2C3E50),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: Colors.white24,
                width: 0.8
            )
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      height: 140,
                      width: 150,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage("https:$mainImage",),
                          fit: BoxFit.cover, // cover, contain, fill, etc.
                        ),
                      )
                  ),

                  Column(

                    children: [
                      SizedBox(height: 28,),
                      Text("Tomorrow",
                        style:
                        TextStyle(
                            color: Color(0xffE6F0FA),
                            fontSize: 23),
                      ),
                      SizedBox(height: 8,),
                      Text("$mainTemp °C",
                        style:
                        TextStyle(
                            color: Color(0xffE6F0FA),
                            fontWeight: FontWeight.bold,
                            fontSize: 28),
                      ),
                      SizedBox(height: 4,),
                      Text(headerText,
                        style:
                        TextStyle(
                            color: Color(0xffE6F0FA),
                            fontSize: 23),
                      ),
                      SizedBox(height: 4,),
                    ],
                  )


                ],
              ),


            ),




            SizedBox(height: 35,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                WeatherItems(
                    name: "Rain",
                    value: "$rainValue%",
                    imagePath: "assets/umbrella.png"
                ),
                WeatherItems(
                    name: "Wind Speed",
                    value: "$windValue km/h",
                    imagePath: "assets/wind.png"
                ),
                WeatherItems(
                    name: "Humidity",
                    value: "$humidityValue%",
                    imagePath: "assets/humidity.png"
                )
              ],
            )
          ],
        ),
      ),
    )
    ;
  }
}
