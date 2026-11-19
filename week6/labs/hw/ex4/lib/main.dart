import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherPage(),
    );
  }
}

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather forecast')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            WeatherCard(
              city: 'Phnom Penh',
              current: 32,
              min: 27,
              max: 35,
              imagePath: 'assets/sunny.png',
              colors: [Color(0xFFFFA726), Color(0xFFFF7043)],
            ),
            SizedBox(height: 16),
            WeatherCard(
              city: 'Tokyo',
              current: 26,
              min: 20,
              max: 29,
              imagePath: 'assets/cloudy.png',
              colors: [Color(0xFF42A5F5), Color(0xFF5C6BC0)],
            ),
            SizedBox(height: 16),
            WeatherCard(
              city: 'Paris',
              current: 30,
              min: 20,
              max: 32,
              imagePath: 'assets/cloudy.png',
              colors: [Color.fromARGB(255, 3, 163, 0), Color(0xFF5C6BC0)],
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  const WeatherCard({
    super.key,
    required this.city,
    required this.current,
    required this.min,
    required this.max,
    required this.imagePath,
    required this.colors,
  });

  final String city;
  final int current;
  final int min;
  final int max;
  final String imagePath;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return PhysicalModel(
      color: Colors.transparent,
      elevation: 8,
      shadowColor: Colors.black38,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(colors: colors),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 38,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage(imagePath),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    city,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$current°C',
                    style: const TextStyle(color: Colors.white, fontSize: 34),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Min: $min°C   Max: $max°C',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
