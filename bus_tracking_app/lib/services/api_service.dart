import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/location_data.dart';
import '../constants.dart';

/// Service for sending location data to the backend API
class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  /// Send location data to the server
  /// Returns true if successful, false otherwise
  Future<bool> sendLocation(LocationData data) async {
    for (int attempt = 1; attempt <= AppConstants.maxRetries; attempt++) {
      try {
        print(
          'Sending location (attempt $attempt/${AppConstants.maxRetries}): ${data.toString()}',
        );

        final response = await http
            .post(
              Uri.parse(AppConstants.apiEndpoint),
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode(data.toJson()),
            )
            .timeout(Duration(seconds: AppConstants.apiTimeoutSeconds));

        if (response.statusCode >= 200 && response.statusCode < 300) {
          print('Location sent successfully: ${response.statusCode}');
          return true;
        } else {
          print('API error: ${response.statusCode} - ${response.body}');
        }
      } catch (e) {
        print('Error sending location (attempt $attempt): $e');

        // If this was the last attempt, return false
        if (attempt == AppConstants.maxRetries) {
          print('All retry attempts failed');
          return false;
        }

        // Wait before retrying (exponential backoff)
        await Future.delayed(Duration(seconds: attempt * 2));
      }
    }

    return false;
  }
}
