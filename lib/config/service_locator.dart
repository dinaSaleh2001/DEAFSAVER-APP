import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:grad/deaf/feauter/friends/friends_injector.dart';
import 'package:grad/deaf/feauter/profile/profile_injector.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api/dio_consumer.dart';
import '../deaf/feauter/auth/auth_injector.dart';

final sl = GetIt.instance;

Future<void> initServices() async {
  await initCore();
  initAuthServices();
  initFriends();
  initProfile();
}

Future<void> initCore() async {
  // Dio
  sl.registerLazySingleton(() => Dio());

  sl.registerLazySingleton<DioConsumer>(() => DioConsumer(dio: sl()));

  final sharedPref = await SharedPreferences.getInstance();

  sl.registerLazySingleton<SharedPreferences>(() => sharedPref);
}
