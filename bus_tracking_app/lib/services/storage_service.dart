import 'package:shared_preferences/shared_preferences.dart';
import '../constants.dart';

/// Service for persistent storage using SharedPreferences
class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  /// Initialize SharedPreferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('StorageService not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // Driver Information
  Future<void> saveDriverInfo(String name, String routeId) async {
    await prefs.setString(AppConstants.keyDriverName, name);
    await prefs.setString(AppConstants.keyRouteId, routeId);
    await prefs.setBool(AppConstants.keySetupComplete, true);
  }

  String? getDriverName() {
    return prefs.getString(AppConstants.keyDriverName);
  }

  String? getRouteId() {
    return prefs.getString(AppConstants.keyRouteId);
  }

  bool isSetupComplete() {
    return prefs.getBool(AppConstants.keySetupComplete) ?? false;
  }

  // Tracking State
  Future<void> setTrackingEnabled(bool enabled) async {
    await prefs.setBool(AppConstants.keyTrackingEnabled, enabled);
  }

  bool getTrackingEnabled() {
    return prefs.getBool(AppConstants.keyTrackingEnabled) ?? false;
  }

  // Clear all data (for testing)
  Future<void> clearAll() async {
    await prefs.clear();
  }
}
