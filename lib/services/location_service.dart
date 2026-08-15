import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  static Future<bool> requestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return permission == LocationPermission.whileInUse || 
           permission == LocationPermission.always;
  }

  static Future<Map<String, dynamic>?> getCurrentAddress() async {
    try {
      bool hasPermission = await requestPermission();
      if (!hasPermission) {
        return {'error': 'يرجى تفعيل صلاحية الموقع'};
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        String address = "${place.locality ?? ''} - ${place.street ?? ''}";

        return {
          'latitude': position.latitude,
          'longitude': position.longitude,
          'address': address.trim().isEmpty ? 'غير معروف' : address,
        };
      }
      return null;
    } catch (e) {
      debugPrint('خطأ في اخذ الموقع: $e');
      return {'error': ' خطأ أثناء اخذ الموقع'};
    }
  }
}