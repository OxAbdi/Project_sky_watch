import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'forecast_report_screen.dart';
import 'weather_model.dart';
import 'weather_service.dart';
import 'forecast_model.dart';
import 'daily_forecast_model.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() {
    return _MainScreenState();
  }
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;
  String tappable = 'not_settings';

  final WeatherService weatherService = WeatherService();
  WeatherModel? weather;
  List<ForecastModel> hourlyForecast = [];
  List<DailyForecastModel> dailyForecast = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchWeatherFor('San Francisco');
  }

  Future<void> fetchWeatherFor(String cityName) async {
    setState(() {
      isLoading = true;
    });
    try {
      final data = await weatherService.getWeather(cityName);
      final forecastData = await weatherService.getForecast(cityName);
      final dailyData = await weatherService.getDailyForecast(cityName);
      setState(() {
        weather = data;
        hourlyForecast = forecastData;
        dailyForecast = dailyData;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void goToForecastTab() {
    setState(() {
      selectedIndex = 2;
      tappable = 'not_settings';
    });
  }

  void onCitySelected(String cityName) {
    fetchWeatherFor(cityName);
    setState(() {
      selectedIndex = 0;
      tappable = 'not_settings';
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(
        onViewFullReport: goToForecastTab,
        weather: weather,
        hourlyForecast: hourlyForecast,
        isLoading: isLoading,
      ),
      SearchScreen(onCitySelected: onCitySelected),
      ForecastReportScreen(
        weather: weather,
        hourlyForecast: hourlyForecast,
        dailyForecast: dailyForecast,
        isLoading: isLoading,
      ),
      Container(),
    ];

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 9, 11, 52),
      body: screens[selectedIndex],
      bottomNavigationBar: Container(
        color: Color.fromARGB(255, 9, 11, 52),
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                  tappable = 'not_settings';
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.home,
                  size: 28,
                  color: selectedIndex == 0 && tappable == 'not_settings'
                      ? Colors.white
                      : Colors.grey,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                  tappable = 'not_settings';
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.search,
                  size: 28,
                  color: selectedIndex == 1 && tappable == 'not_settings'
                      ? Colors.white
                      : Colors.grey,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                setState(() {
                  selectedIndex = 2;
                  tappable = 'not_settings';
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.show_chart,
                  size: 28,
                  color: selectedIndex == 2 && tappable == 'not_settings'
                      ? Colors.white
                      : Colors.grey,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                setState(() {
                  tappable = 'settings';
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.settings,
                  size: 28,
                  color: tappable == 'settings' ? Colors.white : Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
