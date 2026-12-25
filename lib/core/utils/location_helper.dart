import 'dart:async';
import 'dart:io';

import 'package:geolocator/geolocator.dart';

class LocationHelper {
  static Position? currentLocation;
  static Future<Position?> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;
    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      await Geolocator.openLocationSettings();
      return Future.error('Location services are disabled.');
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    currentLocation=await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low);
    return currentLocation;
  }

  static final LocationSettings _locationSettings = Platform.isAndroid
      ? AndroidSettings(
          accuracy: LocationAccuracy.high,
          forceLocationManager: false,
          distanceFilter: 5,
          foregroundNotificationConfig: const ForegroundNotificationConfig(
            notificationText: "running location",
            notificationIcon:
                AndroidResource(name: 'launcher_icon', defType: 'mipmap'),
            notificationTitle: "Running in Background",
            enableWakeLock: true,
          ))
      : Platform.isIOS
          ? AppleSettings(
              accuracy: LocationAccuracy.high,
              pauseLocationUpdatesAutomatically: true,
              showBackgroundLocationIndicator: false,
              distanceFilter: 5)
          : const LocationSettings(
              accuracy: LocationAccuracy.high, distanceFilter: 5);

  static streamLocation() {
    streamSubscription =
        Geolocator.getPositionStream(locationSettings: _locationSettings)
            .listen((event) {
          currentLocation=event;
        });
  }

  static StreamSubscription<Position>? streamSubscription;
}
