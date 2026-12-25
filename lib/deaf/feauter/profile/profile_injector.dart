import 'package:grad/config/service_locator.dart';
import 'package:grad/deaf/feauter/profile/cubit/profile_cubit.dart';
import 'package:grad/deaf/feauter/profile/data/profile_services.dart';

initProfile() {
  sl.registerLazySingleton<ProfileServices>(
    () => ProfileServices(
      dioConsumer: sl(),
      sharedPreferences: sl(),
    ),
  );

  sl.registerFactory<ProfileCubit>(
    () => ProfileCubit(
      profileServices: sl(),
    ),
  );

  // final profileServices = ProfileServices(
  //   dioConsumer: sl(),
  //   sharedPreferences: sl(),
  // );
}
