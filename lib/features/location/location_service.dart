import 'package:geolocator/geolocator.dart';

class LocationFix {
  const LocationFix(this.latitude, this.longitude);
  final double latitude;
  final double longitude;
}

class LocationUnavailable implements Exception {
  const LocationUnavailable(this.message);
  final String message;

  @override
  String toString() => message;
}

abstract interface class LocationService {
  Future<LocationFix> currentPosition();
}

/// Requests a single foreground position only after the user asks for it.
class DeviceLocationService implements LocationService {
  const DeviceLocationService();

  @override
  Future<LocationFix> currentPosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationUnavailable(
        'Location services are off. Enable them or choose a city manually.',
      );
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw const LocationUnavailable(
        'Location permission was denied. Choose a city manually.',
      );
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationUnavailable(
        'Location permission is blocked in device settings. Choose a city manually.',
      );
    }
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
        timeLimit: Duration(seconds: 12),
      ),
    );
    return LocationFix(position.latitude, position.longitude);
  }
}
