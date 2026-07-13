import 'package:flutter/material.dart';
import 'package:project_skywatch/home_screen.dart';
import 'package:project_skywatch/search_screen.dart';

class ForecastReportScreen extends StatefulWidget {
  const ForecastReportScreen({super.key});
  @override
  State<ForecastReportScreen> createState() {
    return _ForecastReportScreenState();
  }
}

class _ForecastReportScreenState extends State<ForecastReportScreen> {
  String selectedNavItem = 'chart';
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
                'Today',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontFamily: 'sans-serif',
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 80),
              Text(
                'May 28, 2021',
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
              children: [
                Padding(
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
                                'FRIDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'May 28',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '32°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset(
                            'assets/images/cloudwithsunrain.png',
                            height: 60,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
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
                                'SATURDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'May 29',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '30°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset('assets/images/storm.png', height: 60),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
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
                                'SUNDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'May 30',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '28°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset(
                            'assets/images/crescent-moon.png',
                            height: 60,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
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
                                'MONDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'May 31',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '29°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset('assets/images/sunny.png', height: 60),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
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
                                'TUESDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'April 1',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '31°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset(
                            'assets/images/cloudwithsunrain.png',
                            height: 60,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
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
                                'WEDNESDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'April 2',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '27°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset('assets/images/storm.png', height: 60),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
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
                                'THURSDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'April 3',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '33°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset('assets/images/sunny.png', height: 60),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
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
                                'FRIDAY',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'April 4',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontFamily: 'sans-serif',
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '26°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                              fontFamily: 'sans-serif',
                            ),
                          ),
                          Image.asset(
                            'assets/images/crescent-moon.png',
                            height: 60,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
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
                setState(() {
                  selectedNavItem = 'chart';
                });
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
