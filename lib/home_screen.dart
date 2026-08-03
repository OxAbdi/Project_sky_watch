import 'package:flutter/material.dart';
import 'weather_model.dart';
import 'weather_icon.dart';
import 'forecast_model.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onViewFullReport;
  final WeatherModel? weather;
  final List<ForecastModel> hourlyForecast;
  final bool isLoading;

  const HomeScreen({
    super.key,
    required this.onViewFullReport,
    required this.weather,
    required this.hourlyForecast,
    required this.isLoading,
  });

  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedTab = 'Forecast';
  String selectedTime = '';

  String getTodayDate() {
    List<String> months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    DateTime now = DateTime.now();
    String monthName = months[now.month - 1];
    return '$monthName ${now.day}, ${now.year}';
  }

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
                  weather.cityName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.white,
                    fontFamily: 'sans-serif',
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Container(
              height: 20,
              width: 100,
              child: Center(
                child: Text(
                  getTodayDate(),
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 28),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        setState(() {
                          selectedTab = 'Forecast';
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          color: selectedTab == 'Forecast'
                              ? Colors.lightBlueAccent
                              : Color.fromARGB(255, 23, 21, 68),
                        ),
                        height: 50,
                        child: Center(
                          child: Text(
                            'Forecast',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        setState(() {
                          selectedTab = 'Air Quality';
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                          color: selectedTab == 'Air Quality'
                              ? Colors.lightBlueAccent
                              : Color.fromARGB(255, 23, 21, 68),
                        ),
                        height: 50,
                        child: Center(
                          child: Text(
                            'Air Quality',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 45),
            Image.asset(getWeatherImage(weather.condition), height: 250),
            SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Text('Temp', style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 8),
                    Text(
                      '${weather.temperature.round()}°',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text('Wind', style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 8),
                    Text(
                      '${weather.windSpeed.round()}km/h',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text('Humidity', style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 8),
                    Text(
                      '${weather.humidity}%',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Today',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontFamily: 'sans-serif',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 80),
                InkWell(
                  onTap: widget.onViewFullReport,
                  child: Text(
                    'View full report',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 75, 117, 209),
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 18),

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
          ],
        ),
      ),
    );
  }
}
