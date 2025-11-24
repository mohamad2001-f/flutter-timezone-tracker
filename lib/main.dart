import 'package:flutter/material.dart';
import 'package:project1/city.dart';
import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

void main() {
  tz.initializeTimeZones(); // initialize timezone database

  runApp(const MyWidget());
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  List<City> cities = [
    City("Berlin", "Europe/Berlin"),
    City("Beirut", "Asia/Beirut"),
    City("London", "Europe/London"),
    City("Sydney", "Australia/Sydney"),
  ];

  late City selectedCity = cities.first;

  String getTimeForCity(City city) {
    final location = tz.getLocation(city.timezone);
    final now = tz.TZDateTime.now(location);
    return DateFormat('EEEE, dd MMM yyyy - HH:mm:ss').format(now);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('TimeZone Tracker'),
          backgroundColor: Colors.amber,
        ),
        body: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text('Select City'),
              DropdownMenu(
                initialSelection: selectedCity.name,
                dropdownMenuEntries: cities.map((city) {
                  return DropdownMenuEntry<String>(
                    value: city.name,
                    label: "City: ${city.name}",
                  );
                }).toList(),
                onSelected: (value) {
                  setState(() {
                    selectedCity = cities.firstWhere(
                      (city) => city.name == value,
                    );
                  });
                },
              ),
              const SizedBox(height: 30),
              Text(
                "Current time in ${selectedCity.name}:",
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),
              // Show live time
              StreamBuilder(
                stream: Stream.periodic(const Duration(seconds: 1)),
                builder: (context, snapshot) {
                  return Text(
                    getTimeForCity(selectedCity),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
