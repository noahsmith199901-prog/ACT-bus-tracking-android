import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/location_data.dart';
import 'storage_service.dart';

/// Service for managing GPS location tracking
class LocationService {
  static final LocationService _instance = LocationService._internal();
  factory LocationService() => _instance;
  LocationService._internal();

  final StorageService _storage = StorageService();

  /// Check and request location permissions
  Future<bool> requestPermissions() async {
    // Check if location service is enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('Location services are disabled');
      return false;
    }

    // Request location permissions
    PermissionStatus status = await Permission.location.request();

    if (status.isGranted) {
      // For Android 10+, also request background location
      if (await Permission.locationAlways.isDenied) {
        status = await Permission.locationAlways.request();
      }
      return status.isGranted || status == PermissionStatus.limited;
    }

    print('Location permission denied');
    return false;
  }

  /// Check if we have the necessary permissions
  Future<bool> hasPermissions() async {
    return await Permission.location.isGranted;
  }

  /// Get current location
  Future<Position?> getCurrentLocation() async {
    try {
      if (!await hasPermissions()) {
        print('No location permission');
        return null;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      return position;
    } catch (e) {
      print('Error getting location: $e');
      return null;
    }
  }

  /// Create LocationData object from current position
  Future<LocationData?> getLocationData() async {
    final position = await getCurrentLocation();
    if (position == null) {
      return null;
    }

    final driverName = _storage.getDriverName();
    final routeId = _storage.getRouteId();

    if (driverName == null || routeId == null) {
      print('Driver info not set');
      return null;
    }

    return LocationData(
      driverId: driverName,
      routeId: routeId,
      latitude: position.latitude,
      longitude: position.longitude,
      timestamp: DateTime.now().toUtc().toIso8601String(),
    );
  }
}
