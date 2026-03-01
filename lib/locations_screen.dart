import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LatLngData {
  final double latitude;
  final double longitude;

  const LatLngData(this.latitude, this.longitude);
}

const Map<String, LatLngData> touristLocations = {
  "البتراء": LatLngData(30.3285, 35.4444),
  "وادي رم": LatLngData(29.5734, 35.4196),
  "البحر الميت": LatLngData(31.5590, 35.4732),
  "المدرج الروماني": LatLngData(31.9517, 35.9382),
  "قلعة عمان": LatLngData(31.9540, 35.9349),
};

class LocationsScreen extends StatefulWidget {
  const LocationsScreen({super.key});

  @override
  State<LocationsScreen> createState() => _LocationsScreenState();
}

class _LocationsScreenState extends State<LocationsScreen> {

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw 'فعّلي GPS';
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw 'تم رفض الإذن';
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw 'فعّلي الإذن من الإعدادات';
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<void> _calculateDistance(String placeName) async {
    try {
      Position userPosition = await _determinePosition();
      final location = touristLocations[placeName]!;

      double distance = Geolocator.distanceBetween(
        userPosition.latitude,
        userPosition.longitude,
        location.latitude,
        location.longitude,
      );

      double distanceKm = distance / 1000;

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(placeName),
          content: Text(
              "المسافة بينك وبين $placeName هي ${distanceKm.toStringAsFixed(2)} كم"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إغلاق"),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("المواقع السياحية"),
        backgroundColor: Colors.pink[200],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: touristLocations.keys.map((placeName) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ElevatedButton(
              onPressed: () => _calculateDistance(placeName),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink[100],
                foregroundColor: Colors.black,
                minimumSize: const Size.fromHeight(55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(placeName),
            ),
          );
        }).toList(),
      ),
    );
  }
}