import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/stop.dart';

class StopDetailScreen extends StatefulWidget {
  final Stop stop;
  const StopDetailScreen({super.key, required this.stop});

  @override
  State<StopDetailScreen> createState() => _StopDetailScreenState();
}

class _StopDetailScreenState extends State<StopDetailScreen> {
  GoogleMapController? mapController;

  @override
  Widget build(BuildContext context) {
    final stop = widget.stop;
    final LatLng stopLocation = LatLng(stop.lat, stop.lng);

    return Scaffold(
      appBar: AppBar(title: Text(stop.name)),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: GoogleMap(
              onMapCreated: (controller) {
                mapController = controller;
              },
              initialCameraPosition: CameraPosition(
                target: stopLocation,
                zoom: 15,
              ),
              markers: {
                Marker(
                  markerId: MarkerId(stop.name),
                  position: stopLocation,
                  infoWindow: InfoWindow(
                    title: stop.name,
                    snippet: "ETA: ${stop.timeDiff} mins",
                  ),
                ),
              },
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(stop.name,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Latitude: ${stop.lat}"),
                  Text("Longitude: ${stop.lng}"),
                  const SizedBox(height: 8),
                  Text("ETA: ${stop.timeDiff} mins"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
