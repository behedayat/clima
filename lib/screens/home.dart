import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/location.dart';
import '../services/networking.dart';
import '../utilities/constants.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool isLoading = true;

  String city = "";
  int temp = 0;
  String condition = "";

  int humidity = 0;
  double wind = 0;
  int pressure = 0;
  int visibility = 0;

  @override
  void initState() {
    super.initState();
    getPermission();
  }

  Future<void> getPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever) {
      getLocation();
    }
  }

  Future<void> getLocation() async {
    Location location = Location();
    await location.getCurrentLocation();

    NetworkHelper networkHelper = NetworkHelper(
      url:
      "https://api.openweathermap.org/data/2.5/weather?lat=${location.latitude}&lon=${location.longitude}&appid=$apiKey&units=metric",
    );

    var data = await networkHelper.getData();

    setState(() {
      city = data['name'];
      temp = data['main']['temp'].toInt();
      condition = data['weather'][0]['main'];

      humidity = data['main']['humidity'];
      wind = data['wind']['speed'].toDouble();
      pressure = data['main']['pressure'];
      visibility = (data['visibility'] / 1000).toInt();

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0B1220), Color(0xFF05080F)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () =>
                          Navigator.pushNamed(context, '/ManageCity'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: () =>
                          Navigator.pushNamed(context, '/Settings'),
                    ),
                  ],
                ),

                const SizedBox(height: 10),


                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.white70),
                    const SizedBox(width: 6),
                    Text(city,
                        style: const TextStyle(
                            fontSize: 26, fontWeight: FontWeight.bold)),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  "$temp°",
                  style: const TextStyle(
                      fontSize: 90, fontWeight: FontWeight.w200),
                ),

                Text(
                  condition,
                  style: const TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 25),

                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      WeatherCard(
                          title: "Humidity", value: "$humidity%"),
                      WeatherCard(
                          title: "Wind", value: "$wind m/s"),
                      WeatherCard(
                          title: "Pressure", value: "$pressure hPa"),
                      WeatherCard(
                          title: "Visibility", value: "$visibility km"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  final String title;
  final String value;

  const WeatherCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFF1C2A3A), Color(0xFF0F172A)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Text(value,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}