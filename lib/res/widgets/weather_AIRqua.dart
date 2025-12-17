import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/res/space_extension.dart';
import '../../view_models/weather_view_model.dart';
import '../app_color.dart';
import '../app_image.dart';

class WeatherAirqua extends StatelessWidget {
  const WeatherAirqua({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeatherViewModel>(
      builder: (context, vm, child) {
        if (vm.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (vm.error != null) {
          return Text(
            "Error: ${vm.error}",
            style: const TextStyle(color: Colors.red),
          );
        }

        if (vm.airQuality == null) {
          return const Text(
            "No data",
            style: TextStyle(color: Colors.white),
          );
        }

        return Container(
          height: 179,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: Colors.white70, strokeAlign: 1),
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
                      const Text(
                        "AIR QUALITY",
                        style: TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                Text(
                  vm.getAqiDescription(vm.airQuality!.aqi),
                  style: const TextStyle(fontSize: 28, color: Colors.white),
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
        );
      },
    );
  }
}



