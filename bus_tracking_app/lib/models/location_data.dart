/// Model representing location data to send to the server
class LocationData {
  final String driverId;
  final String routeId;
  final double latitude;
  final double longitude;
  final String timestamp;

  LocationData({
    required this.driverId,
    required this.routeId,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
  });

  /// Convert to JSON format matching the backend API specification
  Map<String, dynamic> toJson() {
    return {
      'driver_id': driverId,
      'route_id': routeId,
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': timestamp,
    };
  }

  @override
  String toString() {
    return 'LocationData(driver: $driverId, route: $routeId, lat: $latitude, lng: $longitude, time: $timestamp)';
  }
}
