import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/res/app_color.dart';
import 'package:weather_app/res/app_image.dart';
import 'package:weather_app/res/space_extension.dart';
import 'package:weather_app/view_models/weather_view_model.dart';

import '../view_models/location_view_model.dart';

class GeolocationScreen extends StatelessWidget {
   GeolocationScreen({super.key});

  final _fromKey =  GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LocationViewModel>(context);

    return Scaffold(
      body: Form(
        key: _fromKey,
        child: Container(
          height: MediaQuery.of(context).size.height,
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
              ])),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Image.asset(AppImage.weatherImage),
                provider.isLoading
                    ? const CircularProgressIndicator()
                    : Container(
                        width: double.infinity,
                        height: 179,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(19),
                            border: Border.all(color: Colors.white54),
                            gradient: LinearGradient(colors: [
                              AppColor.Gradientbackgroung,
                              AppColor.GradientBackground4
                            ])),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(AppImage.star),
                                  Text(
                                    "Weather current location",
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 19),
                                  ),
                                ],
                              ),
                            ),
                            Center(
                              child: Text(
                                provider.locationMessage,
                                style: const TextStyle(
                                    fontSize: 16, color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                20.vertical,
                Consumer<WeatherViewModel>(
                  builder: (context, value, child) {
                    return TextFormField(
                      controller: value.cityController,
                      style: TextStyle(fontSize: 15, color: Colors.white70),
                      decoration: InputDecoration(
                        labelText: "Enter City Name",
                        labelStyle: TextStyle(color: Colors.white70),
                        focusedBorder: OutlineInputBorder(),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.black54),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.isEmpty) {
                          return "Enter city name";
                        }
                        return null;
                      },
                    );
                  },
                ),



                20.vertical,

                Consumer<WeatherViewModel>(
                  builder: (context, value, child) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shadowColor: Colors.black54,
                        backgroundColor: AppColor.Gradientbackgroung,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        if (_fromKey.currentState!.validate()) {
                          value.setCity(value.cityController.text.trim());
                        }
                      },
                      child: Text("Search City"),
                    );
                  },
                ),

              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          provider.getLocation();
        },
        child: const Icon(Icons.location_on),
      ),
    );
  }
}
