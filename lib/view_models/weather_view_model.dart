import 'dart:convert';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:weather/weather.dart';
import 'package:weather_app/models/dailyForecast.dart';
import 'package:weather_app/services/weather_repo/weather_repo.dart';
import 'package:weather_app/utils/consts/weather_api.dart';
import 'package:http/http.dart' as http;

import '../models/weatherModel.dart';
import '../res/app_image.dart';

class WeatherViewModel extends ChangeNotifier {

   final TextEditingController cityController = TextEditingController();



  String _city = "Islamabad";
   String get city  => _city;

   void setCity(String newCity) {
     _city = newCity;
     getWeather();
     loadDaily();
     notifyListeners();
   }


  WeatherService _weatherService = WeatherService();


  WeatherData? _weatherData;
  bool _isloading = false;
  String? _error;

  Weather? weather;

   List<DailyForecast> _dailyForecast =[];

  List<DailyForecast>  get dailyForecast => _dailyForecast;

  WeatherData? get weatherData => _weatherData;
  bool get isLoading => _isloading;
  String? get error => _error;

   AirQuality? _airQuality;
   bool _isLoadingAQI = false;
   String? _aqiError;

   AirQuality? get airQuality => _airQuality;
   bool get isLoadingAQI => _isLoadingAQI;
   String? get aqiError => _aqiError;






  Future<void> getWeather() async {
    _isloading = true;
    _error = null;
    notifyListeners();

    try {
      // Fallback to last selected city when the input field is empty
      final queryCity = cityController.text.trim().isEmpty
          ? _city
          : cityController.text.trim();

      final weatherResult= await _weatherService.fetchWeather(queryCity);

      _weatherData = weatherResult;


    } catch (e) {
      _error = e.toString();
    }

    _isloading = false;
    notifyListeners();
  }


   Future<List<DailyForecast>> loadDaily() async {
     _isloading = true;
     _error = null;
     notifyListeners();

     try {
       final queryCity = cityController.text.trim().isEmpty
           ? _city
           : cityController.text.trim();

       final daily = await _weatherService.getDailyForcast5day(queryCity);
       _dailyForecast = daily;
       _isloading = false;
       notifyListeners();
       return daily;
     } catch (e) {
       _error = e.toString();
       _isloading = false;
       notifyListeners();
       rethrow;
     }
   }


  Future<void> loadWeatherAndAirQuality() async {
     _isloading = true;
     _error = null;
     notifyListeners();

     try {

       final queryCity = cityController.text.trim().isEmpty
           ? _city
           : cityController.text.trim();

       final daily = await _weatherService.getDailyForcast5day(queryCity);
       _dailyForecast = daily;


       // Air quality is returned as a raw map; you can adapt this if you add
       // a richer model later.
       _airQuality = (await _weatherService.getAirQualityByCity(queryCity)) as AirQuality?;

     } catch (e) {
       _error = e.toString();
     } finally {
       _isloading = false;
       notifyListeners();
     }
   }



   // helper function

   String getAqiDescription(int aqi) {
     switch (aqi) {
       case 1:
         return "1 - Good";
       case 2:
         return "2 - Fair";
       case 3:
         return "3 - Moderate";
       case 4:
         return "4 - Poor";
       case 5:
         return "5 - Very Poor";
       default:
         return "Unknown";
     }
   }




}

extension on List<DailyForecast> {
  get city => city;
}
