class Stop {
  final String name;
  final double lat;
  final double lng;
  final int timeDiff;

  Stop({
    required this.name,
    required this.lat,
    required this.lng,
    required this.timeDiff,
  });

  factory Stop.fromJson(Map<String, dynamic> json) {
    return Stop(
      name: json['stopname'],
      lat: (json['latitude'] as num).toDouble(),
      lng: (json['longitude'] as num).toDouble(),
      timeDiff: (json['timedifference'] as num).toInt(),
    );
  }
}
