import 'package:flutter/material.dart';

void main() => runApp(WeatherApp());

class WeatherApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowMaterialGrid: false,
      title: 'Weather',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        textTheme: TextTheme(
          titleLarge: TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: Colors.indigo)
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: WeatherHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  @override
  _WeatherHomePageState createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final List<String> cities = [
    'Auckland',
    'Delhi',
    'Islamabad',
    'London',
    'Madinah',
    'Manchester',
    'New York',
    'Paris',
    'Sydney',
    'Vancover'

  ];

  String selectedCity = 'Auckland';

  final Map<String, Map<String, dynamic>> weatherData = {
    'London': {
      'temp': 21,
      'description': 'Cloudy',
      'icon': Icons.cloud,
      'humidity': 63,
      'wind': 18,
      'background': [Colors.blue.shade400, Colors.grey.shade400]
    },
      'Auckland': {
      'temp': 12,
      'description': 'Cloudy',
      'icon': Icons.cloud,
      'humidity': 80,
      'wind': 22,
      'background': [const Color.fromARGB(255, 40, 152, 245), Colors.grey.shade400]
    },
      'Manchester': {
      'temp': 17,
      'description': 'Forcast',
      'icon': Icons.cloud,
      'humidity': 60,
      'wind': 18,
      'background': [const Color.fromARGB(255, 61, 145, 214), Colors.grey.shade400]
    },
      'Vancover': {
      'temp': 12,
      'description': 'Cloudy',
      'icon': Icons.cloud,
      'humidity': 89,
      'wind': 6,
      'background': [const Color.fromARGB(255, 31, 90, 138), const Color.fromARGB(255, 156, 152, 152)]
    },
    'Islamabad': {
      'temp': 30,
      'description': 'Sunny',
      'icon': Icons.wb_sunny_rounded,
      'humidity': 20,
      'wind': 7,
      'background': [const Color.fromARGB(255, 236, 177, 39), const Color.fromARGB(255, 245, 165, 44)]
    },
    'Delhi': {
      'temp': 34,
      'description': 'Sunny',
      'icon': Icons.wb_sunny_rounded,
      'humidity': 32,
      'wind': 12,
      'background': [Colors.amber.shade600, Colors.orange.shade400]
    },
      'Madinah': {
      'temp': 44,
      'description': 'Sunny',
      'icon': Icons.wb_sunny_rounded,
      'humidity': 8,
      'wind': 15,
      'background': [const Color.fromARGB(255, 255, 154, 2), const Color.fromARGB(255, 253, 120, 12)]
    },
    'Tokyo': {
      'temp': 27,
      'description': 'Rainy',
      'icon': Icons.beach_access_rounded,
      'humidity': 79,
      'wind': 21,
      'background': [Colors.blueGrey.shade700, Colors.blue.shade200]
    },
    'Paris': {
      'temp': 23,
      'description': 'Clear Sky',
      'icon': Icons.wb_cloudy_outlined,
      'humidity': 46,
      'wind': 14,
      'background': [Colors.blue.shade300, Colors.deepPurpleAccent.shade100]
    },
    'New York': {
      'temp': 28,
      'description': 'Thunderstorm',
      'icon': Icons.flash_on_rounded,
      'humidity': 66,
      'wind': 24,
      'background': [Colors.purple.shade400, Colors.blueGrey.shade900]
    },
    'Sydney': {
      'temp': 25,
      'description': 'Foggy',
      'icon': Icons.blur_on_rounded,
      'humidity': 65,
      'wind': 16,
      'background': [Colors.lightBlue.shade100, Colors.grey.shade300]
    },
  };

  @override
  Widget build(BuildContext context) {
    final data = weatherData[selectedCity];
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App'), 
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Icon(Icons.cloud, color: Colors.blueGrey, size: 32),
      ),
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: data!['background'],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton<String>(
              value: selectedCity,
              icon: Icon(Icons.location_on, color: Colors.blueGrey),
              dropdownColor: Colors.blue[100],
              underline: Container(height: 2, color: Colors.blueAccent),
              style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255), fontSize: 28),
              onChanged: (String? newValue) {
                setState(() {
                  selectedCity = newValue!;
                });
              },
              items: cities
                  .map((city) => DropdownMenuItem(
                        value: city,
                        child: Text(city),
                  ))
                  .toList(),
            ),
            SizedBox(height: 30),
            _weatherCard(data),
          ],
        ),
      ),
    );
  }

  Widget _weatherCard(Map<String, dynamic> data) {
    return Card(
      elevation: 10,
      color: Colors.white.withOpacity(0.92),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      margin: EdgeInsets.symmetric(horizontal: 30),
      child: Padding(
        padding: EdgeInsets.all(26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              data['icon'],
              size: 70,
              color: Colors.blue.shade400,
            ),
            SizedBox(height: 10),
            Text(
              '${data['temp']}°C',
              style: TextStyle(fontSize: 46, fontWeight: FontWeight.bold),
            ),
            Text(
              data['description'],
              style: TextStyle(fontSize: 22, color: Colors.grey[700]),
            ),
            SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _infoTile(
                  icon: Icons.water_drop,
                  label: 'Humidity',
                  value: '${data['humidity']}%',
                ),
                _infoTile(
                  icon: Icons.air_rounded,
                  label: 'Wind',
                  value: '${data['wind']} km/h',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile({required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Icon(icon, color: Colors.blueGrey, size: 26),
        SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
      ],
    );
  }
}
