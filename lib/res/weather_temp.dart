import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/res/space_extension.dart';

import 'app_color.dart';
import 'app_image.dart';

class WeatherTemp extends StatelessWidget {
  final  String startText;
  final String secondText;
  final String thirdText;
  final String imageData;

  const WeatherTemp({super.key, required this.startText, required this.secondText, required this.thirdText, required this.imageData});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 150,
      width: 170,

      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: Color(0xffF7CBFD),strokeAlign: 1),
          gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                AppColor.GradientBackground2,
                AppColor.GradientBackground5,
              ])
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [

                  Image.asset(imageData),
                  10.horizental,
                  Text(startText,style: TextStyle( color: Colors.white70),),

                ],


              ),
            ),
            10.vertical,

            Text(secondText,style: TextStyle(fontSize: 19,color: Colors.white70,fontWeight: FontWeight.bold),),
            Text(thirdText,style: TextStyle(fontSize: 19,color: Colors.white70,fontWeight: FontWeight.bold),),





          ],
        ),
      ),
    );
  }
}
