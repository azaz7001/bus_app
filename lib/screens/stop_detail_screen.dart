import 'package:flutter/material.dart';
import '../models/stop.dart';

class StopDetailScreen extends StatelessWidget {
  final Stop stop;

  const StopDetailScreen({super.key, required this.stop});

  String get eta =>
      "${(stop.lat + stop.lng).toStringAsFixed(2)} mins"; // simple placeholder

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(stop.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              stop.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(stop.description),
            const SizedBox(height: 12),
            Text("Latitude: ${stop.lat}"),
            Text("Longitude: ${stop.lng}"),
            const SizedBox(height: 12),
            Text("ETA: $eta"),
          ],
        ),
      ),
    );
  }
}
