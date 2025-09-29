import 'package:flutter/material.dart';
import 'models/air_quality.dart';
import 'services/aqicn_service.dart';
import 'utils/aqi_utils.dart';

const String kAqiToken = '66f65c1fb5bc4ee678fc6fb530ea76c30d42e7a9';
const String kDefaultCity = 'bangkok';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'warisarapm25',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AqiPage(),
    );
  }
}

class AqiPage extends StatefulWidget {
  const AqiPage({super.key});

  @override
  State<AqiPage> createState() => _AqiPageState();
}

class _AqiPageState extends State<AqiPage> {
  late AqicnService _service;
  late Future<AirQuality> _future;

  @override
  void initState() {
    super.initState();
    _service = AqicnService(token: kAqiToken);
    _future = _service.fetchByCity(kDefaultCity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Air Quality Index (AQI)'),
        backgroundColor: const Color.fromARGB(255, 247, 167, 227),
      ),
      body: Center(
        child: FutureBuilder<AirQuality>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (!snapshot.hasData) {
              return const Text('No data');
            }

            final data = snapshot.data!;
            final now = DateTime.now().toString();

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // City
                  const Text(
                    'City:',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    data.city,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: aqiColor(data.aqi),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.face, size: 64, color: Colors.black),
                        Text(
                          data.aqi.toString(),
                          style: const TextStyle(
                            fontSize: 45,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          aqiLabel(data.aqi),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 20,
                        color: const Color.fromARGB(255, 159, 226, 161),
                        child: const Center(
                          child: Text("Good", style: TextStyle(fontSize: 10)),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 20,
                        color: const Color.fromARGB(255, 247, 238, 164),
                        child: const Center(
                          child: Text(
                            "Moderate",
                            style: TextStyle(fontSize: 8),
                          ),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 20,
                        color: const Color.fromARGB(255, 247, 180, 79),
                        child: const Center(
                          child: Text(
                            "Unhealthy for Sensitive",
                            style: TextStyle(fontSize: 8),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 20,
                        color: const Color.fromARGB(255, 252, 102, 91),
                        child: const Center(
                          child: Text(
                            "Unhealthy",
                            style: TextStyle(fontSize: 8),
                          ),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 20,
                        color: const Color.fromARGB(255, 203, 63, 228),
                        child: const Center(
                          child: Text(
                            "Very\nUnhealthy",
                            style: TextStyle(fontSize: 8),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                      Container(
                        width: 50,
                        height: 20,
                        color: const Color.fromARGB(255, 155, 110, 93),
                        child: const Center(
                          child: Text(
                            "Hazardous",
                            style: TextStyle(fontSize: 8),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 24),

                  // Temperature
                  Text(
                    'Temperature : ${data.temperatureC?.toStringAsFixed(1) ?? "N/A"} °C',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Updated time
                  Text(
                    'Updated: $now',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
