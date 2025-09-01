
import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:weather/Services/weatherUrls.dart';


import 'package:http/http.dart' as http;

import '../Weather_Api_Model/Weather_Api_Model.dart';

class weatherServices
{


  String getDayName(String dateStr) {

    DateTime dateTime = DateTime.parse(dateStr);

    return DateFormat('EEE').format(dateTime);
  }

  Future<weatherApiForecastModel> getWeather(String CityName)async
  {


    await Future.delayed(Duration(seconds: 1));
    String Url=WeatherUrls.forecastApi(CityName);

    final response= await http.get(Uri.parse(Url));

    if(response.statusCode==200)
      {
        var data=jsonDecode(response.body);
        return weatherApiForecastModel.fromJson(data);
      }
    else
      {
        throw Exception("Failed to load weather");
      }


  }





}