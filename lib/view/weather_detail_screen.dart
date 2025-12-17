import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/res/app_image.dart';
import 'package:weather_app/res/space_extension.dart';

import '../res/app_color.dart';

import '../res/weather_temp.dart';
import '../res/widgets/daily_forecast_container.dart';
import '../res/widgets/weather_AIRqua.dart';
import '../view_models/weather_view_model.dart';

class WeatherDetailScreen extends StatelessWidget {
  const WeatherDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providerDetail = Provider.of<WeatherViewModel>(context, listen: false);

    return Scaffold(
      body: FutureBuilder(
        future: providerDetail.loadDaily(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }  else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No forecast data"));
          }


          return Container(
            padding: const EdgeInsets.only(top: 50),
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColor.Gradientbackgroung,
                  AppColor.GradientBackground3,
                  AppColor.GradientBackground4,
                  AppColor.GradientBackground5,
                ],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Consumer<WeatherViewModel>(
                builder: (context, providerDetail, _) {
                  return Column(
                    children: [
                      Text(
                        providerDetail.city,
                        style: const TextStyle(
                            fontSize: 24, color: Colors.white70),
                      ),
                      Consumer<WeatherViewModel>(
                        builder: (context, value, child) {
                          final weather = value.weatherData;
                          return Text(
                            "Max: ${weather?.maxTemp}° / Min: ${weather?.minTemp}°",
                            style: const TextStyle(
                                fontSize: 18, color: Colors.white70),
                          );
                        },
                      ),
                      25.vertical,
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "5-Days Forecast",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      8.vertical,

                      Consumer<WeatherViewModel>(builder: (context, value, child) {
                        return SizedBox(
                          height: 120,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: value.dailyForecast.length,
                            itemBuilder: (context, index) {
                              final dayData = value.dailyForecast[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: DailyForecastContainer(
                                  degree: dayData.temp,
                                  imageData: dayData.iconsUrl,
                                  day: dayData.day,
                                ),
                              );
                            },
                          ),
                        );

                      },),



                      20.vertical,
                    // WeatherAirqua(),
                     Container(
                        height: 179,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(
                              color: Colors.white70, strokeAlign: 1),
                          gradient: LinearGradient(
                            begin: Alignment.topRight,
                            end: Alignment.bottomLeft,
                            colors: [
                              AppColor.GradientBackground2,
                              AppColor.GradientBackground5,
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(9),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Row(
                                  children: [
                                    Image.asset(AppImage.crosshair),
                                    10.horizental,
                                    const Text("AIR QUALITY",
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white70)),
                                  ],
                                ),
                              ),
                              const Text(
                                "3-Low Health Risk",
                                style: TextStyle(
                                    fontSize: 28, color: Colors.white),
                              ),
                              10.vertical,
                              Divider(
                                height: 10,
                                thickness: 5,
                                color: AppColor.GradientBackground5,
                              ),
                            ],
                          ),
                        ),
                      ),
                      20.vertical,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          WeatherTemp(
                            startText: 'Sunrise',
                            imageData: AppImage.star,
                            secondText: "5:28 AM",
                            thirdText: "Sunset: 7:25 PM",
                          ),
                          WeatherTemp(
                            startText: 'UV Index',
                            imageData: AppImage.star,
                            secondText: "4",
                            thirdText: "Moderate",
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
