import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:weather/Utiles.dart';
import 'package:weather/WeatherAppScreen/weather_7Day.dart';
import 'package:weather/WeatherComponents/Weather_ByTime_Container.dart';
import 'package:weather/WeatherComponents/Weather_Main_Container.dart';
import 'package:weather/WeatherComponents/Weather_items.dart';

import '../Services/weatherServices.dart';
import '../Weather_Api_Model/Weather_Api_Model.dart';

class WeatherHomescreen extends StatefulWidget {
  const WeatherHomescreen({super.key});

  @override
  State<WeatherHomescreen> createState() => _WeatherHomescreenState();
}

class _WeatherHomescreenState extends State<WeatherHomescreen> {

  late Future<weatherApiForecastModel> ?featureWeather;
  TextEditingController cityController=TextEditingController(text: "Faisalabad");
  final weatherServices WeatherServices=weatherServices();

  void fetchWeather()
  {
    try
    {
      setState(() {
        featureWeather=weatherServices().getWeather(cityController.text.trim().toString());
      });

    }
    catch(e)
    {
      Utils().toastMesseges("Error: ${e.toString()}");
      setState(() {
        cityController.text = "Faisalabad"; // Revert to default city
        featureWeather = weatherServices().getWeather("Faisalabad"); // Refetch default weather
      });
    }

  }


  void _showUpdateDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
       // surfaceTintColor: Colors.redAccent,
        backgroundColor: Color(0xff2C3E50),
        title: const Text('Update City',style:
          TextStyle(
              color: Color(0xffE6F0FA),
              fontWeight: FontWeight.bold,
              fontSize: 23),
        ),
        content: TextFormField(
          controller: cityController,
          cursorColor: Color(0xffE6F0FA),
          decoration:  InputDecoration(
            labelText: "Enter City name",
            labelStyle: TextStyle(
              color: Color(0xffE6F0FA),
            ),
            enabledBorder: OutlineInputBorder(
                borderSide:const BorderSide(
                    color: Colors.black12,
                    width: 2
                ),
                borderRadius: BorderRadius.circular(12)

            ),

            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Colors.black12,
                    width: 2
                ),
                borderRadius: BorderRadius.circular(12)
            ),



          ),
          style: TextStyle(
            color: Color(0xffE6F0FA),
            fontFamily: "Poppins",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Close dialog
            child: const Text('Cancel',
            style: TextStyle(
              color: Colors.redAccent
            ),
            ),
          ),
          TextButton(
            onPressed: () {
              if (cityController.text.isNotEmpty) {
                fetchWeather();// Call update callback
                Navigator.pop(context); // Close dialog
              }
            },
            child: const Text('Update',
            style: TextStyle(
              color: Colors.green
            ),
            ),
          ),
        ],

      ),
    );

  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchWeather();
  }







  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A252F),
      body: RefreshIndicator(
        onRefresh: () async {
          fetchWeather();
        },
        color: Colors.green, // optional: spinner color
        backgroundColor: Color(0xFF1A252F),
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: FutureBuilder<weatherApiForecastModel> (
              future: featureWeather,
              builder: (context,snapshot){
                if(snapshot.connectionState==ConnectionState.waiting)
                {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 350,),
                        Center(child:
                        SpinKitWaveSpinner(
                          size: 70,
                          duration: Duration(seconds: 3),
                          color: Colors.grey,
                          trackColor: Colors.green,
                          waveColor: Colors.green.shade300,

                        )

                        ),
                      ],
                    ),
                  );
                }

                if(snapshot.hasError)
                {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 350),
                        Text("Error loading weather: ${snapshot.error}", style: TextStyle(color: Color(0xffE6F0FA))),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              cityController.text = "Faisalabad";
                              fetchWeather();
                            });
                          },
                          child: Text("Retry with Faisalabad"),
                        ),
                      ],
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(child: Text('Nothing to display'));
                }

                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                    SizedBox(height: 50,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Text("Today ${snapshot.data!.location!.name.toString()}",
                                style:
                                TextStyle(
                                    color: Color(0xffE6F0FA),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 23),
                              ),
                            ),
                            Spacer(),
                            IconButton(
                                onPressed: (){
                                  _showUpdateDialog();
                                },
                                icon: Icon(
                                  Icons.more_vert,
                                  color: Color(0xffE6F0FA),)
                            )
                          ],
                        ),

                        SizedBox(height: 4,),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Text(snapshot.data!.forecast!.forecastday![0].date.toString(),
                            style:
                            TextStyle(
                                color: Color(0xffE6F0FA),
                                fontSize: 15),
                          ),
                        ),

                        WeatherMainContainer(
                            mainImage: snapshot.data!.forecast!.forecastday![0].day!.condition!.icon.toString(),
                            headerText: snapshot.data!.forecast!.forecastday![0].day!.condition!.text.toString(),
                            mainTemp:snapshot.data!.current!.tempC.toString(),
                            hTemp: snapshot.data!.forecast!.forecastday![0].day!.maxtempC!.toString(),
                            lTemp: snapshot.data!.forecast!.forecastday![0].day!.mintempC!.toString(),
                            rainValue: snapshot.data!.forecast!.forecastday![0].day!.dailyChanceOfRain!.toString(),
                            windValue: snapshot.data!.forecast!.forecastday![0].day!.maxwindKph!.toString(),
                            humidityValue: snapshot.data!.forecast!.forecastday![0].day!.avghumidity!.toString(),
                            type: 0,

                        ),
                        SizedBox(height: 8,),
                        Row(
                          children: [
                            Text("Today",
                              style:
                              TextStyle(
                                  color: Color(0xffFFFF99),
                                  fontSize: 22,
                              fontWeight: FontWeight.bold
                              ),
                            ),

                            Spacer(),

                            TextButton(
                                onPressed: (){
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context)=>Weather7day(weatherModel: snapshot.data!))
                                  );
                                },
                                child: Text("Next 7 Days >",
                                  style:
                                  TextStyle(
                                      color: Color(0xffE6F0FA),
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold
                                  ),
                                ),

                            )


                          ],
                        ),

                        SizedBox(
                          height: 130,
                          child: ListView.builder(
                              physics: AlwaysScrollableScrollPhysics(
                                parent: BouncingScrollPhysics(),
                              ),

                            scrollDirection: Axis.horizontal,
                              itemCount: snapshot.data!.forecast!.forecastday![0].hour!.length,
                              itemBuilder: (context,index){

                              return WeatherBytimeContainer(
                                  time: snapshot.data!.forecast!.forecastday![0].hour![index].time.toString(),
                                  mainIcon: snapshot.data!.forecast!.forecastday![0].hour![index].condition!.icon.toString(),
                                  temp: snapshot.data!.forecast!.forecastday![0].hour![index].tempC.toString()

                              );

                              }

                          ),
                        )




                      ],
                    ),
                  ),
                );






              }

          ),
        ),
      ),
    
    );
  }
}
