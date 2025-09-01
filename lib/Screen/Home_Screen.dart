import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:icons_plus/icons_plus.dart';
import 'package:weather/Components/My_Api_Condition_Container.dart';
import 'package:weather/Components/My_Round_Button.dart';
import 'package:weather/Components/My_TextForm_Field.dart';
import 'package:weather/Utiles.dart';
import '../Components/My_Snack_Bar.dart';
import '../Weather_Api_Model/WeatherModel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}



class _HomeScreenState extends State<HomeScreen> {

  TextEditingController cityContoller=TextEditingController();
  String ?apiError;
  bool is_loading=false;
  weatherApiModel? apiModel;



  void getWeather() async {

    String city = cityContoller.text.trim().toString();
    const String apiKey = "495bc1d3ffb74a95aa250856250707";
    const String baseUrl = "http://api.weatherapi.com/v1/current.json";

    final url = Uri.parse('$baseUrl?key=$apiKey&q=$city');

    setState(() {
      is_loading = true;
      apiError = null;
      apiModel = null;
    });

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);


        if (data.containsKey('error'))
        {
          setState(() {
            apiError = data['error']['message'];
            apiModel = null;
            is_loading = false;
          });

          Utils().toastMesseges('Error occurred: $apiError');

        }
        else
        {
          setState(() {
            apiModel = weatherApiModel.fromJson(data);
            apiError = null;
            is_loading = false;
          });

          Utils().toastMessegessuccess("Data loaded");

        }
      }
      else
      {
        throw Exception('Failed to load weather data: ${response.statusCode}');
      }
    }
    catch (e)
    {
      setState(() {
        is_loading = false;
        apiError = e.toString();
        apiModel = null;
      });

      MySnackBar().ShowSnackbarError(context, e.toString());
    }

  }





@override
  void initState() {
    // TODO: implement initState
    super.initState();
    cityContoller.text="Faisalabad";
    getWeather();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(5),
          child: apiModel==null && apiError==null?
          Center(child: CupertinoActivityIndicator(
            radius: 15.0, // Default is 10.0
          ), )
              :

              apiError!=null ? Center(child: Text(apiError.toString())):

                  SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 40,),
                        CityInfoTemp(apiModel, getWeather),
                    
                        MyTextformField(
                            PreIcon: Icons.location_city_rounded,
                            hintText: "Enter City Name i.e(Lahore)",
                            Controller: cityContoller
                        ),
                    
                        MyRoundButton(
                            text: "Search",
                            ontap: getWeather,
                            isloading: is_loading
                        ),
                    
                        SizedBox(height: 30,),

                        WeatherDetail(apiModel),


                        SizedBox(height: 20,),
                        Text("Last Updated :${apiModel!.current!.lastUpdated.toString()}",
                          style: TextStyle(fontSize: 18,color: Colors.lightBlueAccent,fontWeight: FontWeight.bold),
                        ),


                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                      ],
                    ),
                  ),
        )

        ,

      ),
    );
  }
}








Widget CityInfoTemp( weatherApiModel ?apiModel, VoidCallback getWeather)
{
  return  Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4,vertical: 5),
    child: Row(
      children: [
        Expanded(
          child: ListTile(
            title: Row(
              children: [
                Text(apiModel!.location!.name.toString(),
                  style: TextStyle(fontSize: 25,color: Colors.lightBlueAccent,fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 18,),
                Text("${apiModel!.current!.tempC.toString()}°C",
                  style: TextStyle(fontSize: 25,color: Colors.lightBlueAccent,fontWeight: FontWeight.bold),
                ),
              ],
            ),
            subtitle: Text(
                "${apiModel!.location!.region.toString()}    ${apiModel!.location!.country.toString()}  "
            ),
          ),
        ),
        SizedBox(width: 20,),
        IconButton(
            onPressed: getWeather,
            icon: Icon(IonIcons.reload_circle,
              color: Colors.green,
              size: 40,
            )
        )

      ],
    ),
  );
}





Widget WeatherDetail(weatherApiModel ?apiModel)
{
  return  Container(
    height: 400,
    width: 330,
    decoration:BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(20)


    ),
    child: Column(
      children: [

        SizedBox(height: 20,),

        MySmallContainer(
            myimagepath: apiModel!.current!.condition!.icon.toString(),
            Name:apiModel!.current!.condition!.text.toString()
        ),

        SizedBox(height: 40,),

        Text(" U.V :${apiModel!.current!.uv.toString()}",
          style: TextStyle(fontSize: 20,color: Colors.redAccent,fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10,),
        Text(" Humidity :${apiModel!.current!.humidity.toString()}",
          style: TextStyle(fontSize: 20,color: Colors.blueAccent,fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10,),
        Text(" Heat index :${apiModel!.current!.heatindexC.toString()}",
          style: TextStyle(fontSize: 20,color: Colors.black26,fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10,),
        Text("Cloud :${apiModel!.current!.visKm.toString()}%",
          style: TextStyle(fontSize: 20,color: Colors.purpleAccent,fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10,),
        Text(" Wind(Kph) :${apiModel!.current!.windKph.toString()}",
          style: TextStyle(fontSize: 20,color: Colors.black54,fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10,),
        Text(" Visibility(km) :${apiModel!.current!.visKm.toString()}",
          style: TextStyle(fontSize: 20,color: Colors.lightBlueAccent,fontWeight: FontWeight.bold),
        ),

      ],
    ),

  );

}
