import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/stop.dart';
import 'stop_detail_screen.dart';

class StopsListScreen extends StatefulWidget {
  const StopsListScreen({super.key});

  @override
  State<StopsListScreen> createState() => _StopsListScreenState();
}

class _StopsListScreenState extends State<StopsListScreen> {
  List<Stop> stops = [];
  List<Stop> filteredStops = [];
  Set<String> favoriteNames = {};

  @override
  void initState() {
    super.initState();
    loadStops();
    loadFavorites();
  }

  Future<void> loadStops() async {
    final String response =
        await rootBundle.loadString('assets/mock/stops.json');
    final data = json.decode(response) as List;
    setState(() {
      stops = data.map((json) => Stop.fromJson(json)).toList();
      filteredStops = stops;
    });
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      favoriteNames = prefs.getStringList('favorites')?.toSet() ?? <String>{};
    });
  }

  Future<void> toggleFavorite(String name) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (favoriteNames.contains(name)) {
        favoriteNames.remove(name);
      } else {
        favoriteNames.add(name);
      }
      prefs.setStringList('favorites', favoriteNames.toList());
    });
  }

  void filterStops(String query) {
    setState(() {
      filteredStops = stops
          .where(
              (stop) => stop.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bus Stops"),
        actions: [
          IconButton(
            icon: const Icon(Icons.star),
            onPressed: () {
              setState(() {
                filteredStops =
                    stops.where((s) => favoriteNames.contains(s.name)).toList();
              });
            },
          )
        ],
      ),
      body: Column(
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: "Search stop...",
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: filterStops,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredStops.length,
              itemBuilder: (context, index) {
                final stop = filteredStops[index];
                final isFav = favoriteNames.contains(stop.name);
                return ListTile(
                  title: Text(stop.name),
                  subtitle: Text("ETA: ${stop.timeDiff} mins"),
                  trailing: IconButton(
                    icon: Icon(isFav ? Icons.star : Icons.star_border),
                    onPressed: () => toggleFavorite(stop.name),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => StopDetailScreen(stop: stop)),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
