import 'package:flutter/material.dart';
import 'package:weather/WeatherAppScreen/weather_HomeScreen.dart';
import 'package:weather/WeatherComponents/Weather_Forecast_Container.dart';

import '../WeatherComponents/Weather_Main_Container.dart';
import '../Weather_Api_Model/Weather_Api_Model.dart';

class Weather7day extends StatelessWidget {
  final weatherApiForecastModel weatherModel;

  const Weather7day({super.key,
    required this.weatherModel
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A252F),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           SizedBox(height: 45,),
           Align(
             alignment: Alignment.topLeft,
             child: Container(
               height: 40,
               width: 48,
               decoration: BoxDecoration(
                 color: Color(0xff2C3E50),
                 borderRadius: BorderRadius.circular(25)
               ),
               child: Center(
                 child: IconButton(
                     onPressed: (){
                       Navigator.push(
                           context,
                           MaterialPageRoute(builder: (context)=>WeatherHomescreen())
                       );
                     },
                     icon: Icon(Icons.arrow_back,
                     color: Color(0xffE6F0FA),
                       size: 25,
                     )
                 ),
               ),
             ),
           ),

           SizedBox(height: 5,),
           WeatherMainContainer(
             mainImage: weatherModel.forecast!.forecastday![1].day!.condition!.icon.toString(),
             headerText: weatherModel.forecast!.forecastday![1].day!.condition!.text.toString(),
             mainTemp:weatherModel.forecast!.forecastday![1].day!.maxtempC!.toString(),
             rainValue:weatherModel.forecast!.forecastday![1].day!.dailyChanceOfRain!.toString(),
             windValue: weatherModel.forecast!.forecastday![1].day!.maxwindKph!.toString(),
             humidityValue: weatherModel.forecast!.forecastday![1].day!.avghumidity!.toString(),

           ),

           Expanded(
             child: ListView.builder(
                 physics: AlwaysScrollableScrollPhysics(
                   parent: BouncingScrollPhysics(),
                 ),
                 itemCount: weatherModel.forecast!.forecastday!.length-2,
                 itemBuilder: (context,indext){

                   final  index=indext+2;

                   return WeatherForecastContainer(
                       date:weatherModel.forecast!.forecastday![index].date.toString() ,
                       mainIcon: weatherModel.forecast!.forecastday![index].day!.condition!.icon.toString(),
                       maxTemp: weatherModel.forecast!.forecastday![index].day!.maxtempC!.toString(),
                       minTemp: weatherModel.forecast!.forecastday![index].day!.mintempC!.toString(),
                       headerText: weatherModel.forecast!.forecastday![index].day!.condition!.text.toString()
                   );

                 }
             ),
           )


         ],


        ),
      ),

    );
  }
}
