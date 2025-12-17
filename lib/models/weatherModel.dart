import 'package:flutter/material.dart';

class WeatherData{

  final String date;
  final String day;
  final int maxTemp;
  final int minTemp;
  final List<HourlyWeather> hourlyWeather;

  WeatherData({
    required this.date,
    required this.day,
    required this.maxTemp,
    required this.minTemp,
    required this.hourlyWeather
});


  factory WeatherData.fromJson(Map<String ,dynamic> json){
    return WeatherData(
        date: "",
        day: "",
        maxTemp: json['main']['temp_max'].round(),
        minTemp: json['main']['temp_min'].round(),
        hourlyWeather: [],
    );

  }
}

class HourlyWeather{
  final String time;
  final int temperature;
  final String imageData;


  HourlyWeather({
    required this.time,
    required this.temperature,
    required this.imageData,

});


}