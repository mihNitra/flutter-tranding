import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: WeatherReport(),
  ));
}

class WeatherReport extends StatelessWidget {
  const WeatherReport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[400],
      appBar: AppBar(
        title: Text('Weather Report'),
        centerTitle: true,
        backgroundColor: Colors.blue[400],
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {},
        ),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          margin: EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.blue[500],
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                spreadRadius: 0,
                blurRadius: 2,
                
              )
            ]
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Main weather info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.wb_sunny, size: 50, color: Colors.yellowAccent),
                      SizedBox(width: 100),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sunny',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                          Text(
                            'Phnom Penh',
                            style: TextStyle(fontSize: 16, color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    '32°',
                    style: TextStyle(fontSize: 40, color: Colors.white),
                  ),
                ],
              ),
              SizedBox(
                height: 60,
                
                ),// Hourly forecast
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  HourlyForecast(icon: Icons.wb_sunny, hour: 'Now', temp: '32°'),
                  HourlyForecast(icon: Icons.wb_sunny, hour: '10AM', temp: '33°'),
                  HourlyForecast(icon: Icons.wb_sunny_outlined, hour: '11AM', temp: '34°'),
                  HourlyForecast(icon: Icons.cloud, hour: '12PM', temp: '33°'),
                  
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HourlyForecast extends StatelessWidget {
  final IconData icon;
  final String hour;
  final String temp;

  const HourlyForecast(
      {super.key, required this.icon, required this.hour, required this.temp});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.yellowAccent),
        SizedBox(height: 5),
        Text(hour, style: TextStyle(color: Colors.white)),
        SizedBox(height: 5),
        Text(temp,
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    );
  }
}