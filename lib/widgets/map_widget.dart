import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

Future<List<LatLng>> fetchRoute({
  required LatLng start,
  required LatLng end,
}) async {
  final url = Uri.parse(
    'http://127.0.0.1:8989/route'
    '?point=${start.latitude},${start.longitude}'
    '&point=${end.latitude},${end.longitude}'
    '&profile=car&type=json&elevation=false&points_encoded=false',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    final paths = data['paths'];
    if (paths != null && paths.isNotEmpty) {
      final coords = paths[0]['points']['coordinates'] as List;
      return coords
          .map<LatLng>((c) => LatLng(c[1], c[0]))
          .toList(); // [lon, lat] => LatLng(lat, lon)
    } else {
      throw Exception('No route found');
    }
  } else {
    throw Exception('Failed to load route: ${response.statusCode}');
  }
}

class MapWidget extends StatefulWidget {
  final LatLng pickupLocation;
  final LatLng deliveryLocation;

  const MapWidget({
    super.key,
    required this.pickupLocation,
    required this.deliveryLocation,
  });

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  List<LatLng> routePoints = [];

  @override
  void initState() {
    super.initState();
    _loadRoute();
  }

  Future<void> _loadRoute() async {
    try {
      final points = await fetchRoute(
        start: widget.pickupLocation,
        end: widget.deliveryLocation,
      );
      setState(() {
        routePoints = points;
      });
    } catch (e) {
      debugPrint('Route fetch error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final center = LatLng(
      (widget.pickupLocation.latitude + widget.deliveryLocation.latitude) / 2,
      (widget.pickupLocation.longitude + widget.deliveryLocation.longitude) / 2,
    );

    return FlutterMap(
      options: MapOptions(initialCenter: center, initialZoom: 10),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          //urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
          //subdomains: const ['a', 'b', 'c'],
          userAgentPackageName: 'com.example.app',
        ),
        if (routePoints.isNotEmpty)
          PolylineLayer(
            polylines: [
              Polyline(points: routePoints, strokeWidth: 4, color: Colors.blue),
            ],
          ),
        MarkerLayer(
          markers: [
            Marker(
              width: 40,
              height: 40,
              point: widget.pickupLocation,
              alignment: Alignment.topCenter,
              child: const Icon(
                Icons.location_on,
                color: Colors.green,
                size: 40,
              ),
            ),
            Marker(
              width: 40,
              height: 40,
              point: widget.deliveryLocation,
              alignment: Alignment.topCenter,
              child: const Icon(Icons.location_on, color: Colors.red, size: 40),
            ),
          ],
        ),
      ],
    );
  }
}
