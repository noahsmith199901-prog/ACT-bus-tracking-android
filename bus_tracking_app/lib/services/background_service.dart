import 'package:workmanager/workmanager.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../constants.dart';
import 'location_service.dart';
import 'api_service.dart';
import 'storage_service.dart';

/// Background task handler - runs even when app is closed
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      print('Background task started: $task');

      // Initialize services
      final storage = StorageService();
      await storage.init();

      // Check if tracking is enabled
      if (!storage.getTrackingEnabled()) {
        print('Tracking is disabled, skipping');
        return Future.value(true);
      }

      final locationService = LocationService();
      final apiService = ApiService();

      // Get location data
      final locationData = await locationService.getLocationData();

      if (locationData != null) {
        // Send to server
        await apiService.sendLocation(locationData);
      } else {
        print('Could not get location data');
      }

      return Future.value(true);
    } catch (e) {
      print('Error in background task: $e');
      return Future.value(false);
    }
  });
}

/// Service for managing background location tracking
class BackgroundService {
  static final BackgroundService _instance = BackgroundService._internal();
  factory BackgroundService() => _instance;
  BackgroundService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Initialize background service
  Future<void> init() async {
    // Initialize notifications
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initSettings = InitializationSettings(android: androidSettings);
    await _notificationsPlugin.initialize(initSettings);

    // Create notification channel for Android
    const androidChannel = AndroidNotificationChannel(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      description: 'Shows when bus tracking is active',
      importance: Importance.low,
    );

    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(androidChannel);

    // Initialize WorkManager
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  }

  /// Start background tracking with persistent notification
  Future<void> startTracking() async {
    print('Starting background tracking');

    // Show persistent notification
    await _showNotification();

    // Schedule periodic background task every 10 seconds
    await Workmanager().registerPeriodicTask(
      'location_tracking_task',
      'locationUpdate',
      frequency: Duration(seconds: AppConstants.updateIntervalSeconds),
      constraints: Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
    );
  }

  /// Stop background tracking and remove notification
  Future<void> stopTracking() async {
    print('Stopping background tracking');

    // Cancel all tasks
    await Workmanager().cancelAll();

    // Remove notification
    await _notificationsPlugin.cancel(AppConstants.notificationId);
  }

  /// Show persistent notification
  Future<void> _showNotification() async {
    const androidDetails = AndroidNotificationDetails(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      channelDescription: 'Shows when bus tracking is active',
      importance: Importance.low,
      priority: Priority.low,
      ongoing: true,
      autoCancel: false,
      icon: '@mipmap/ic_launcher',
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _notificationsPlugin.show(
      AppConstants.notificationId,
      'Bus Tracking Active',
      'Sending location updates every ${AppConstants.updateIntervalSeconds} seconds',
      notificationDetails,
    );
  }

  /// Update notification (e.g., when tracking state changes)
  Future<void> updateNotification(String title, String body) async {
    const androidDetails = AndroidNotificationDetails(
      AppConstants.notificationChannelId,
      AppConstants.notificationChannelName,
      importance: Importance.low,
      priority: Priority.low,
      ongoing: true,
      autoCancel: false,
      icon: '@mipmap/ic_launcher',
    );

    const notificationDetails = NotificationDetails(android: androidDetails);

    await _notificationsPlugin.show(
      AppConstants.notificationId,
      title,
      body,
      notificationDetails,
    );
  }
}
