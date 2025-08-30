import 'package:evide_assignment/screens/screens%20stops_list_screen.dart';
import 'package:flutter/material.dart';
//import 'screens/stops_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Evide Bus Stops',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const StopsListScreen(),
    );
  }
}
