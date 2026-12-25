import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:url_launcher/url_launcher.dart';

import 'local_notification.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;

class FirebaseNotifications {
  static FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  static String? accessToken;

  // Never commit the service account key. For local testing only, pass it with
  // --dart-define. In production, send notifications from a backend server.
  static const String _serviceAccountBase64 =
      String.fromEnvironment('FCM_SERVICE_ACCOUNT_BASE64');

  static init() async {
    await FirebaseMessaging.instance
        .requestPermission(sound: true, badge: true, alert: true)
        .then((settings) =>
            print("Settings registered: ${settings.authorizationStatus}"));
    await _getAccessToken();
    await token();
  }

  static listen() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("On Message : ${message.data}");
      var id = message.data["id"];
      _showLocalNotification(id, message.notification);
      _handleMessage(message);
    });
    firebaseMessaging.getInitialMessage().then((message) {
      print("Initial Message : ${message?.data}");
      if (message!=null) {
        _handleMessage(message);
      }

    });
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("On Message Opened App : ${message.data}");
      _handleMessage(message);
    });
  }

  static _handleMessage(RemoteMessage message) {
    if (message.data.containsKey('lat') && message.data.containsKey('lng')) {
      final double latitude = double.parse(message.data['lat']);
      final double longitude = double.parse(message.data['lng']);
      _openGoogleMaps(latitude, longitude);
    }
  }

  static _openGoogleMaps(double latitude, double longitude) async {
    try {
      final url =
          'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
      await launchUrl(Uri.parse(url));
    } catch (e) {
      print(e);
    }
  }

  static _showLocalNotification(
    id,
    RemoteNotification? message,
  ) async {
    if (message != null) {
      final title = message.title;
      final body = message.body;
      if ((title != null && title.isNotEmpty) ||
          (body != null && body.isNotEmpty)) {
        await LocalNotifications.show(
          id: int.tryParse(id.toString()) ?? 100,
          title: title ?? "",
          body: body ?? "",
        );
      }
    }
  }

  static Future<String?> token() async {
    try {
      final token = await FirebaseMessaging.instance.getToken();
      print("FCM Token ===========>");
      print(token);
      return token;
    } catch (e) {
      print(e);
      return null;
    }
  }

  static Future<String?> _getAccessToken() async {
    try {
      if (_serviceAccountBase64.isEmpty) {
        print("FCM_SERVICE_ACCOUNT_BASE64 is not set: sending is disabled");
        return null;
      }
      final serviceAccountJson =
          json.decode(utf8.decode(base64.decode(_serviceAccountBase64)));

      final scopes = ["https://www.googleapis.com/auth/firebase.messaging"];

      final client = await auth.clientViaServiceAccount(
          auth.ServiceAccountCredentials.fromJson(serviceAccountJson), scopes);
      final credentials = await auth.obtainAccessCredentialsViaServiceAccount(
          auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
          scopes,
          client);
      client.close();
      accessToken = credentials.accessToken.data;
      return credentials.accessToken.data;
    } catch (e) {
      print(e);
      return null;
    }
  }

  static final Dio _dio = Dio(BaseOptions(
    baseUrl: "https://fcm.googleapis.com/v1/projects/filewav-21afa/",
    receiveDataWhenStatusError: true,
    connectTimeout: const Duration(milliseconds: 60 * 1000),
    sendTimeout: const Duration(milliseconds: 60 * 1000),
    receiveTimeout: const Duration(milliseconds: 60 * 1000),
  ))
    ..options.headers = {'Authorization': "Bearer $accessToken"};

  static Future<void> sendTopicNotification(
      {required String topic,
      required String title,
      required String body,
      Map<String, dynamic>? jsonData}) async {
    try {
      final data = {
        "message": {
          "topic": topic,
          "notification": {"title": title, "body": body},
          "data": jsonData
        }
      };

      await _dio.post("messages:send", data: json.encode(data));
      print("Notification Sent Success");
    } catch (e) {
      print(e);
    }
  }

  static Future<void> sendUsersNotification(
      {required List<String> registrationIds,
      required String title,
      required String body,
      Map<String, dynamic>? jsonData}) async {
    try {
      for (var e in registrationIds) {
        final data = {
          "message": {
            "token": e,
            "notification": {"title": title, "body": body},
            "data": jsonData
          }
        };

        await _dio.post("messages:send", data: json.encode(data));
        print("Notification Sent Success");
      }
    } catch (e) {
      print(e);
    }
  }
}
