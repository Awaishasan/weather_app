import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/res/app_color.dart';

class DailyForecastContainer extends StatelessWidget {
  final String day;
  final int degree;
  final String imageData;

  const DailyForecastContainer({
    Key? key,
    required this.day,
    required this.degree,
    required this.imageData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient:  LinearGradient(
            colors: [
              AppColor.tealBlue,
              AppColor.lightBlue,

            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(9),
        width: 70,
        height: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "$degree°C",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            Image.network(
              imageData,
              height: 40,
              width: 40,
              fit: BoxFit.cover,
            ),

            Text(
              day,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
