# ACT - College Bus Tracking System

## Project Overview
ACT is a comprehensive system designed to track college buses in real-time. The primary component is a robust Android mobile application used by bus drivers to broadcast their location to a central server.

## Components

### 1. Bus Tracking App (Android)
Located in `bus_tracking_app/`, this is a Flutter-based application designed for reliability and ease of use.

**Key Features:**
- **Background Tracking**: Uses `WorkManager` to send GPS coordinates every 10 seconds, even when the app is minimized or closed.
- **Persistent Service**: Foreground service with notification ensures the Android system keeps the tracking active.
- **Offline Capable**: First-time setup saves driver info locally; tracking resumes automatically if the app is restarted.
- **Simple UI**: One-tap Enable/Disable interface for drivers.

## Setup & usage

### Driver App Setup
1. **Install APK**: Deploy the `app-release.apk` to driver phones.
2. **First Run**: Enter Driver Name and Route ID (e.g., "Vachik hopar", "Route A").
3. **Start**: Tap "Start Tracking".

### Backend Integration
The app sends `POST` requests to the configured API endpoint with the following JSON payload:
```json
{
  "driver_id": "Driver Name",
  "route_id": "Route ID",
  "latitude": 40.1814,
  "longitude": 44.5144,
  "timestamp": "2026-02-06T21:02:08+04:00"
}
```

To configure the API endpoint, edit `bus_tracking_app/lib/constants.dart`.

## Development
- **Framework**: Flutter (Dart)
- **Minimum Android SDK**: 21
- **Target Android SDK**: 36
