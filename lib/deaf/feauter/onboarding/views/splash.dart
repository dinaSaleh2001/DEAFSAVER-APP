import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/config/connection_checker/connection_listener.dart';
import 'package:grad/config/service_locator.dart';
import 'package:grad/core/firebase/firebase_storage_helper.dart';
import 'package:grad/core/notifications/firebase_notification.dart';
import 'package:grad/core/notifications/local_notification.dart';
import 'package:grad/deaf/feauter/onboarding/views/internet.dart';
import 'package:grad/deaf/feauter/onboarding/views/introduction1.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/widget/custom_popup.dart';

class SplashScreen extends StatefulWidget {
  static const path = '/splash';
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  late StreamSubscription _connectionChangeStream;

  bool isOffline = false;

  @override
  initState() {
    super.initState();
    _init();
  }

  _init()async{
   await LocalNotifications.initialize();
    await FirebaseNotifications.init();
    await FirebaseNotifications.listen();
    _startDelay();
    final connectionStatus = ConnectionStatusSingleton.getInstance();
    _connectionChangeStream = connectionStatus.connectionChange.listen(
      connectionChanged,
    );
  }

  Future<bool> checkConnectionForFirstTime() async {
    final connectionStatus = ConnectionStatusSingleton.getInstance();
    final isConnected = await connectionStatus.checkConnection();

    if (!isConnected) {
      await Future.delayed(const Duration(seconds: 1));
      GoRouter.of(context).go(InternetConnectionScreen.path);
    }

    return isConnected;
  }

  void connectionChanged(dynamic hasConnection) {
    isOffline = !hasConnection;

    if (isOffline) {
      CustomPopup.show(
        context: context,
        message: 'No internet connection, please check your connection.',
        leftLabel: 'Ok',
        leftAction: () => GoRouter.of(context).pop(),
      );
    }
  }

  @override
  void dispose() {
    _connectionChangeStream.cancel();
    super.dispose();
  }

  bool _showContent = false;

  void _startDelay() {
    Future.delayed(const Duration(seconds: 1), () async {
      setState(() => _showContent = true);
      Future.delayed(const Duration(seconds: 3));
      final res = await checkConnectionForFirstTime();
      if (!res) return;

      if (!context.mounted) return;
      _navigateToNextRoute();
    });
  }

  _navigateToNextRoute() async {
    final isFirstTime = sl<SharedPreferences>().getBool('isFirstTime') ?? true;

    if (isFirstTime) {
      await sl<SharedPreferences>().setBool('isFirstTime', false);
      GoRouter.of(context).go(Introduction1Screen.path);
      return;
    } else {
      final email = sl<SharedPreferences>().getString('email');
      if (email != null) {
        GoRouter.of(context).go('/featuredview');
        return;
      } else {
        GoRouter.of(context).go('/signup');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff1F0683),
              Colors.black,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: _showContent
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.headphones_rounded,
                        size: 70,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Deaf Saver',
                      style: TextStyle(
                        fontSize: 45,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                )
              : const CircularProgressIndicator(), // Show a loading indicator while waiting
        ),
      ),
    );
  }
}
