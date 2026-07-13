import 'package:flutter/material.dart';
import 'forecast_report_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedTab = 'Forecast';
  String report = 'Null';
  String selectedNavItem = 'home';
  String selectedTime = '14.00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 9, 11, 52),
      appBar: AppBar(backgroundColor: Color.fromARGB(255, 9, 11, 52)),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'San Fransisco',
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
                'May 28, 2021',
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
          Image.asset('assets/images/cloudwithsunrain.png', height: 250),
          SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text('Temp', style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 8),
                  Text(
                    '32°',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
              Column(
                children: [
                  Text('Wind', style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 8),
                  Text(
                    '10km/h',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
              Column(
                children: [
                  Text('Humidity', style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 8),
                  Text(
                    '75%',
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
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForecastReportScreen(),
                    ),
                  );
                },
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
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      setState(() {
                        selectedTime = '14.00';
                      });
                    },
                    child: Container(
                      width: 140,
                      height: 95,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: selectedTime == '14.00'
                            ? Colors.lightBlueAccent
                            : Color.fromARGB(255, 23, 21, 68),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/cloudwithsunrain.png',
                              height: 50,
                            ),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '14.00',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '32°',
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
                  SizedBox(width: 12),
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      setState(() {
                        selectedTime = '15.00';
                      });
                    },
                    child: Container(
                      width: 140,
                      height: 95,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: selectedTime == '15.00'
                            ? Colors.lightBlueAccent
                            : Color.fromARGB(255, 23, 21, 68),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            Image.asset('assets/images/storm.png', height: 50),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '15.00',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '30°',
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
                  SizedBox(width: 12),
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      setState(() {
                        selectedTime = '16.00';
                      });
                    },
                    child: Container(
                      width: 140,
                      height: 95,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: selectedTime == '16.00'
                            ? Colors.lightBlueAccent
                            : Color.fromARGB(255, 23, 21, 68),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            Image.asset('assets/images/sunny.png', height: 50),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '16.00',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '29°',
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
                  SizedBox(width: 12),
                  InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      setState(() {
                        selectedTime = '17.00';
                      });
                    },
                    child: Container(
                      width: 140,
                      height: 95,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: selectedTime == '17.00'
                            ? Colors.lightBlueAccent
                            : Color.fromARGB(255, 23, 21, 68),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/crescent-moon.png',
                              height: 50,
                            ),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '17.00',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  '24°',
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
                ],
              ),
            ),
          ),
        ],
      ),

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
                  selectedNavItem = 'home';
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.home,
                  size: 28,
                  color: selectedNavItem == 'home' ? Colors.white : Colors.grey,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SearchScreen()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.search,
                  size: 28,
                  color: selectedNavItem == 'search'
                      ? Colors.white
                      : Colors.grey,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ForecastReportScreen(),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.show_chart,
                  size: 28,
                  color: selectedNavItem == 'chart'
                      ? Colors.white
                      : Colors.grey,
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                setState(() {
                  selectedNavItem = 'settings';
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.settings,
                  size: 28,
                  color: selectedNavItem == 'settings'
                      ? Colors.white
                      : Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
