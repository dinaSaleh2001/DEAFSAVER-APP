import 'package:grad/config/service_locator.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';
import 'package:grad/deaf/feauter/friends/data/friends_services.dart';

initFriends() {
  sl.registerLazySingleton<FriendsServices>(
    () => FriendsServices(
      dioConsumer: sl(),
      sharedPreferences: sl(),
    ),
  );

  sl.registerFactory<FriendsCubit>(
    () => FriendsCubit(
      friendsServices: sl(),
    ),
  );
}
