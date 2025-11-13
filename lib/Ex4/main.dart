import 'package:flutter/material.dart';

enum Weather implements Comparable<Weather> {
  phnompenh(
    city: 'Phnom Penh',
    temperature: 12.2,
    min: 10.0,
    max: 30.0,
    image: '../assets/ex4/cloudy.png',
    colors: [Colors.purpleAccent, Color.fromARGB(255, 159, 13, 195)], // purple-blue gradient
  ),
  paris(
    city: 'Paris',
    temperature: 22.2,
    min: 10.0,
    max: 40.0,
    image: '../assets/ex4/sunnyCloudy.png',
    colors: [Color.fromARGB(255, 12, 211, 138), Color(0xFF92FE9D)], // aqua-green gradient
  ),
  rome(
    city: 'Rome',
    temperature: 45.2,
    min: 10.0,
    max: 40.0,
    image: '../assets/ex4/sunny.png',
    colors: [Color.fromARGB(255, 214, 77, 104), Color.fromARGB(255, 240, 13, 81)], // orange-red gradient
  ),
  toulouse(
    city: 'Toulouse',
    temperature: 45.2,
    min: 10.0,
    max: 40.0,
    image: '../assets/ex4/veryCloudy.png',
    colors: [ Color(0xFFFFA17F), Color.fromARGB(255, 240, 169, 29)], // peach to dark-blue gradient
  );

  final String city;
  final double temperature;
  final double min;
  final double max;
  final String image;
  final List<Color> colors;

  const Weather({
    required this.city,
    required this.temperature,
    required this.min,
    required this.max,
    required this.image,
    required this.colors,
  });

  @override
  int compareTo(Weather other) => city.compareTo(other.city);
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.lightBlueAccent,
          centerTitle: true,
          title: const Text(
            'Weather Forecast',
            style: TextStyle( 
              color: Colors.white,
              fontWeight: FontWeight.bold),
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: Icon(Icons.menu, color: Colors.white, size: 28),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(40.0),
          child: ListView.separated(
            itemCount: Weather.values.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final weather = Weather.values[index];
              return WeatherCard(weather: weather);
            },
          ),
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  final Weather weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final gradColors = weather.colors;
    return PhysicalModel(
      color: Colors.transparent,
      elevation: 8,
      shadowColor: Colors.black,
      borderRadius: BorderRadius.circular(16.0),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Image.asset(weather.image, width: 36, height: 36),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          weather.city,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Min: ${weather.min}°C',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Max: ${weather.max}°C',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  '${weather.temperature}°C',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: -20,
            top: -10,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
