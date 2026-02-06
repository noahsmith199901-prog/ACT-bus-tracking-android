/// Application constants - API endpoint and configuration
class AppConstants {
  // TODO: Replace with actual Django backend URL from your college server
  static const String apiEndpoint = 'https://your-college-server.com/api/bus-location/';
  
  // Location update interval in seconds
  static const int updateIntervalSeconds = 10;
  
  // API timeout settings
  static const int apiTimeoutSeconds = 10;
  static const int maxRetries = 3;
  
  // SharedPreferences keys
  static const String keyDriverName = 'driver_name';
  static const String keyRouteId = 'route_id';
  static const String keyTrackingEnabled = 'tracking_enabled';
  static const String keySetupComplete = 'setup_complete';
  
  // Notification settings
  static const String notificationChannelId = 'bus_tracking_channel';
  static const String notificationChannelName = 'Bus Tracking';
  static const int notificationId = 1;
}
