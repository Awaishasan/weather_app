import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weather_app/models/dailyForecast.dart';
import '../../models/weatherModel.dart';
import '../../utils/consts/weather_api.dart';

class WeatherService {
// weather hourly forecast

  Future<WeatherData> fetchWeather(String city) async {
    try {
      // Guard against empty city names which cause "Nothing to geocode" /
      // other 400 errors from the OpenWeather API.
      if (city.isEmpty) {
        throw Exception("City name cannot be empty");
      }

      final forecastUrl =
          "https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$WEATHER_API_KEY&units=metric";
      final forecastResponse = await http.get(Uri.parse(forecastUrl));

      if (forecastResponse.statusCode == 200) {
        final data = json.decode(forecastResponse.body);

        List<HourlyWeather> hourly =
            (data['list'] as List<dynamic>).take(12).map((slot) {
          final time = DateFormat.Hm()
              .format(DateTime.fromMillisecondsSinceEpoch(slot['dt'] * 1000));
          return HourlyWeather(
            time: time,
            temperature: (slot['main']['temp'] as num).toDouble().round(),
            imageData:
                "https://openweathermap.org/img/wn/${slot['weather'][0]['icon']}@2x.png",
          );
        }).toList();

        return WeatherData(
          date: DateFormat('MMM, d').format(DateTime.now()),
          day: DateFormat('EEEE').format(DateTime.now()),
          maxTemp:
              (data['list'][0]['main']['temp_max'] as num).toDouble().round(),
          minTemp:
              (data['list'][0]['main']['temp_min'] as num).toDouble().round(),
          hourlyWeather: hourly,
        );
      } else {
        throw Exception("Failed to load forecast: ${forecastResponse.body}");
      }
    } catch (e) {
      throw Exception("Error fetching weather: $e");
    }
  }

  // weather daily forecast

  Future<List<DailyForecast>> getDailyForcast5day(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$WEATHER_API_KEY&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("Forcast Error :${response.body}");
    }

    final data = json.decode(response.body);
    final List list = data['list'];
    final int tzOffset = (data['city']?['timezone'] ?? 0) as int;

    final Map<String, List<dynamic>> groups = {};
    for (final item in list) {
      final dt =
          DateTime.fromMillisecondsSinceEpoch(item['dt'] * 1000, isUtc: true)
              .add(Duration(seconds: tzOffset));
      final key = DateFormat('yyyy-MM-dd').format(dt);
      groups.putIfAbsent(key, () => []).add(item);
    }


    final List<DailyForecast> out = [];
    final todayKey = DateFormat('yyyy-MM-dd')
        .format(DateTime.now().toUtc().add(Duration(seconds: tzOffset)));

    for (final entry in groups.entries) {


      final slots = entry.value;


      dynamic chosen = slots.first;
      for (final s in slots) {
        if ((s['dt_txt'] as String).contains("12:00:00")) {
          chosen = s;
          break;
        }
      }

      final int maxTemp = slots
          .map<int>((s) => ((s['main']['temp_max'] as num).toDouble()).round())
          .reduce((a, b) => a > b ? a : b);

      final localDate = DateFormat('yyyy-MM-dd').parse(entry.key);
      final dayName = DateFormat('E').format(localDate);

      final icon = chosen['weather'][0]['icon'];
      out.add(DailyForecast(
        day: dayName,
        temp: maxTemp,
        iconsUrl: "https://openweathermap.org/img/wn/$icon@2x.png",
      ));
    }


    out.sort((a, b) => 0);
    return out.take(5).toList();
  }

  // get air quantity
  // Future<AirQuality> getAirQuality(double lat, double lon) async {
  //   final url = Uri.parse(
  //       "https://api.openweathermap.org/data/2.5/air_pollution?lat=$lat&lon=$lon&appid=$WEATHER_API_KEY");
  //
  //   final response = await http.get(url);
  //
  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     return AirQuality.fromJson(data);
  //   } else {
  //     throw Exception("Failed to load air quality");
  //   }
  // }


  Future<Map<String, dynamic>> getAirQualityByCity(String city) async {
    final urlWeather =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$WEATHER_API_KEY";
    final resWeather = await http.get(Uri.parse(urlWeather));
    final weatherData = json.decode(resWeather.body);

    final lat = weatherData['coord']['lat'];
    final lon = weatherData['coord']['lon'];

    final urlAir =
        "https://api.openweathermap.org/data/2.5/air_pollution?lat=$lat&lon=$lon&appid=$WEATHER_API_KEY";
    final resAir = await http.get(Uri.parse(urlAir));
    final airData = json.decode(resAir.body);

    return {
      "aqi": airData['list'][0]['main']['aqi'],
      "components": airData['list'][0]['components'],
    };
  }

}