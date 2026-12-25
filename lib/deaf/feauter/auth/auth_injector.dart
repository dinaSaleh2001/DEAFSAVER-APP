import 'package:grad/config/service_locator.dart';
import 'package:grad/deaf/feauter/auth/data/auth_services.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';

initAuthServices() {
  sl.registerLazySingleton(
    () => AuthServices(
      dioConsumer: sl(),
      sharedPreferences: sl(),
    ),
  );

  sl.registerFactory(
    () => AuthCubit(
      authServices: sl(),
    ),
  );
}
