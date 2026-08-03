import 'dart:convert';
import 'package:http/http.dart' as http;
import 'weather_model.dart';
import 'forecast_model.dart';
import 'daily_forecast_model.dart';

class WeatherService {
  final String apiKey = '2919d80e0ee0189c80f8121b086382a1';

  Future<WeatherModel> getWeather(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return WeatherModel.fromJson(data);
    } else {
      throw Exception('Failed to load weather data');
    }
  }

  Future<List<ForecastModel>> getForecast(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<dynamic> list = data['list'];

      List<ForecastModel> forecastList = [];
      for (var item in list) {
        forecastList.add(ForecastModel.fromJson(item));
      }

      return forecastList.take(4).toList();
    } else {
      throw Exception('Failed to load forecast data');
    }
  }

  Future<List<DailyForecastModel>> getDailyForecast(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<dynamic> list = data['list'];

      Map<String, dynamic> pickedForDate = {};
      for (var item in list) {
        String fullDateTime = item['dt_txt'];
        String datePart = fullDateTime.split(' ')[0];
        String timePart = fullDateTime.split(' ')[1];

        if (!pickedForDate.containsKey(datePart)) {
          pickedForDate[datePart] = item;
        } else if (timePart == '12:00:00') {
          pickedForDate[datePart] = item;
        }
      }

      List<DailyForecastModel> dailyList = [];
      pickedForDate.forEach((date, item) {
        dailyList.add(DailyForecastModel.fromJson(item));
      });

      return dailyList;
    } else {
      throw Exception('Failed to load daily forecast data');
    }
  }
}
