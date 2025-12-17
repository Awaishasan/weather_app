import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';

import '../services/weather_repo/location_service.dart';

class LocationViewModel extends ChangeNotifier {
  String locationMessage = "Press the button to get location";
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<void> getLocation() async {
    _isLoading = true;
    notifyListeners();

    try {
      Position? position = await LocationService.getCurrentLocation();

      locationMessage =
      "Latitude: ${position?.latitude},\n Longitude: ${position?.longitude}";
    } catch (e) {
      locationMessage = "Error: $e";
    }

    _isLoading = false;
    notifyListeners();
  }
}
