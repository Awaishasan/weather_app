import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/res/app_color.dart';
import 'package:weather_app/res/app_image.dart';
import 'package:weather_app/res/app_string.dart';
import 'package:weather_app/res/space_extension.dart';
import 'package:weather_app/view_models/weather_view_model.dart';

class WeatherScreen extends StatelessWidget {

  const WeatherScreen({super.key, });

  @override
  Widget build(BuildContext context) {
    final weatherVM = Provider.of<WeatherViewModel>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: FutureBuilder(
          future: weatherVM.getWeather(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.blue),
              );

            }
            if(weatherVM.error != null){
              return Center(child: Text(weatherVM.error!),);
            }

            if (weatherVM.weatherData == null) {
              return const Center(child: Text("No weather data"));
            }

            if (snapshot.hasError) {
              return Center(
                child: Text("Error: ${snapshot.error}"),
              );
            }


            return Consumer<WeatherViewModel>(
                builder: (context, value, child) {
                  final weather = value.weatherData;


                  if (weather == null) {
                    return const Center(
                      child: Text("No weather data available"),
                    );
                  }


                  return Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColor.Gradientbackgroung,

                              AppColor.GradientBackground3,
                              AppColor.GradientBackground4,
                              AppColor.GradientBackground5,
                            ]

                        )
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Image.asset(AppImage.weatherImage),
                          Text("${weather.hourlyWeather[0].temperature}°C",
                            style: TextStyle(
                              fontSize: 60, color: Colors.white),),
                          Text(AppString.Precipitations, style: TextStyle(
                              fontSize: 20, color: Colors.white),),


                          Text(
                            "Max: ${weather.maxTemp}° / Min: ${weather.minTemp}°",
                            style: const TextStyle(fontSize: 18,color: Colors.white70),
                          ),




                          Image.asset(AppImage.house),

                          Container(
                            width: double.infinity,
                            height: 200,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,

                                    colors: [
                                      AppColor.Gradientbackgroung,
                                      AppColor.GradientBackground4
                                    ])
                            ),
                            child: Column(

                              children: [
                                Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Consumer<WeatherViewModel>(
                                      builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment
                                              .spaceBetween,
                                          children: [
                                            Text(
                                              value.weatherData!.day,
                                              style: const TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight
                                                      .bold,
                                                  color: Colors.white
                                              ),
                                            ),
                                            Text(
                                              value.weatherData!.date,
                                              style: TextStyle(
                                                fontSize: 20,
                                                color: Colors.white,
                                              ),
                                            ),


                                          ],
                                        );
                                      },)

                                ),
                                Divider(),
                                Consumer<WeatherViewModel>(
                                  builder: (context, value, child) {
                                    return Expanded(
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: weather.hourlyWeather.length,
                                        itemBuilder: (context, index) {
                                          final item = weather.hourlyWeather[index];

                                          return Padding(
                                            padding: const EdgeInsets.all(
                                                8.0),
                                            child: Container(
                                              width: 70,
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 8),
                                              padding: EdgeInsets.all(5),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withOpacity(0.2),
                                                borderRadius: BorderRadius
                                                    .circular(16),
                                              ),

                                              child: Column(
                                                children: [
                                                  Text(
                                                    "${item.temperature}°",
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16),),
                                                  8.vertical,
                                                  Image.network(
                                                    item.imageData,
                                                    scale: 0.8,),

                                                  Text(item.time,
                                                    style: TextStyle(
                                                        color: Colors
                                                            .white70,
                                                        fontSize: 14),)
                                                ],
                                              ),
                                            ),
                                          );
                                        },),
                                    );
                                  },)
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                });
          } ) );
  }
}




