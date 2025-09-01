import 'package:flutter/material.dart';

class WeatherBytimeContainer extends StatelessWidget {
  final String time;
  final String mainIcon;
  final String temp;
  const WeatherBytimeContainer({super.key,
    required this.time,
    required this.mainIcon,
    required this.temp
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 3),
      child: Container(
        height: 110,
        width: 90,
        decoration: BoxDecoration(
            color:Color(0xff2C3E50),
            borderRadius: BorderRadius.circular(9)
        ),
        child: Center(
          child: Column(

            children: [
              SizedBox(height: 10,),
              Text(time.split(" ")[1],
                style:
                TextStyle(
                    color: Color(0xffB0B0B0),
                    fontSize: 18),
              ),
              SizedBox(height: 3,),

          Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage("https:$mainIcon",),
                  fit: BoxFit.cover, // cover, contain, fill, etc.
                ),
              )
          ),
              SizedBox(height: 3,),


              Text("$temp°",
                style:
                TextStyle(
                    color: Color(0xffE6F0FA),
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),



            ],
          ),
        ),
      ),
    );
  }
}
