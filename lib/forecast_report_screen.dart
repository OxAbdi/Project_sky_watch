import 'package:flutter/material.dart';
import 'weather_model.dart';
import 'weather_icon.dart';
import 'forecast_model.dart';
import 'daily_forecast_model.dart';

class ForecastReportScreen extends StatefulWidget {
  final WeatherModel? weather;
  final List<ForecastModel> hourlyForecast;
  final List<DailyForecastModel> dailyForecast;
  final bool isLoading;

  const ForecastReportScreen({
    super.key,
    required this.weather,
    required this.hourlyForecast,
    required this.dailyForecast,
    required this.isLoading,
  });

  @override
  State<ForecastReportScreen> createState() {
    return _ForecastReportScreenState();
  }
}

class _ForecastReportScreenState extends State<ForecastReportScreen> {
  String selectedTime = '';

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return Container(
        color: Color.fromARGB(255, 9, 11, 52),
        child: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    if (widget.weather == null) {
      return Container(
        color: Color.fromARGB(255, 9, 11, 52),
        child: Center(
          child: Text(
            'Could not load weather data',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final weather = widget.weather!;

    return Container(
      color: Color.fromARGB(255, 9, 11, 52),
      child: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Forecast report',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.white,
                    fontFamily: 'sans-serif',
                  ),
                ),
              ],
            ),
            SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  weather.cityName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontFamily: 'sans-serif',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 40),
                Text(
                  '${weather.temperature.round()}°C - ${weather.condition}',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: widget.hourlyForecast.map((item) {
                    bool isSelected = selectedTime == item.time;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          setState(() {
                            selectedTime = item.time;
                          });
                        },
                        child: Container(
                          width: 140,
                          height: 95,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: isSelected
                                ? Colors.lightBlueAccent
                                : Color.fromARGB(255, 23, 21, 68),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              children: [
                                Image.asset(
                                  getWeatherImage(item.condition),
                                  height: 50,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.time,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      '${item.temperature.round()}°',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            SizedBox(height: 36),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Next forecast',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontFamily: 'sans-serif',
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.calendar_month,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 18),

            Expanded(
              child: ListView(
                children: widget.dailyForecast.map((day) {
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 23, 21, 68),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 20,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              children: [
                                Text(
                                  day.dayName,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontFamily: 'sans-serif',
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  day.dateLabel,
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontFamily: 'sans-serif',
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              '${day.temperature.round()}°C',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 32,
                                fontFamily: 'sans-serif',
                              ),
                            ),
                            Image.asset(
                              getWeatherImage(day.condition),
                              height: 60,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
