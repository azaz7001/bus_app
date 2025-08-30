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
  Set<int> favoriteIds = {};

  @override
  void initState() {
    super.initState();
    loadStops();
    loadFavorites();
  }

  Future<void> loadStops() async {
    final String response = await rootBundle.loadString(
      'assets/mock/stops.json',
    );
    final data = json.decode(response) as List;
    setState(() {
      stops = data.map((json) => Stop.fromJson(json)).toList();
      filteredStops = stops;
    });
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      favoriteIds =
          prefs.getStringList('favorites')?.map(int.parse).toSet() ?? {};
    });
  }

  Future<void> toggleFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (favoriteIds.contains(id)) {
        favoriteIds.remove(id);
      } else {
        favoriteIds.add(id);
      }
      prefs.setStringList(
        'favorites',
        favoriteIds.map((e) => e.toString()).toList(),
      );
    });
  }

  void filterStops(String query) {
    setState(() {
      filteredStops =
          stops
              .where(
                (stop) => stop.name.toLowerCase().contains(query.toLowerCase()),
              )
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
                    stops.where((s) => favoriteIds.contains(s.id)).toList();
              });
            },
          ),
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
                final isFav = favoriteIds.contains(stop.id);
                return ListTile(
                  title: Text(stop.name),
                  subtitle: Text(stop.description),
                  trailing: IconButton(
                    icon: Icon(isFav ? Icons.star : Icons.star_border),
                    onPressed: () => toggleFavorite(stop.id),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StopDetailScreen(stop: stop),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
