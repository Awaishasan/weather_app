class DailyForecast{

  final int temp;
  final String day;
  final String iconsUrl;


  DailyForecast({
    required this.day,
    required this.temp,
    required this.iconsUrl,

});


}

class AirQuality {
  final int aqi;

  AirQuality({required this.aqi});

  factory AirQuality.fromJson(Map<String, dynamic> json) {
    return AirQuality(aqi: json['list'][0]['main']['aqi']);
  }
}