import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:grad/config/service_locator.dart';
import 'package:grad/core/utils/app_vars.dart';
import 'package:grad/deaf/feauter/auth/presentation/manger/authcubit/auth_cubit.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/change_password_view.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/login_view.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/reset_password.dart';
import 'package:grad/deaf/feauter/auth/presentation/views/sign_view.dart';
import 'package:grad/deaf/feauter/featured/views/featured_view.dart';
import 'package:grad/deaf/feauter/friends/cubit/friends_cubit.dart';
import 'package:grad/deaf/feauter/friends/views/friend_requests_view.dart';
import 'package:grad/deaf/feauter/friends/views/my_friends_view.dart';
import 'package:grad/deaf/feauter/onboarding/views/introduction1.dart';
import 'package:grad/deaf/feauter/onboarding/views/introduction2.dart';
import 'package:grad/deaf/feauter/onboarding/views/introduction3.dart';
import 'package:grad/deaf/feauter/speechtotext/speechtotext.dart';
import 'package:grad/deaf/feauter/texttospeech/texttospeech.dart';
import 'package:grad/deaf/feauter/transformation/view/transformation_view.dart';
import 'package:grad/voltanier/featurevoltner/featurevoltner_view.dart';

import '../../deaf/feauter/friends/views/search_friends.dart';
import '../../deaf/feauter/onboarding/views/internet.dart';
import '../../deaf/feauter/onboarding/views/splash.dart';
import '../../deaf/feauter/profile/cubit/profile_cubit.dart';
import '../../deaf/feauter/profile/views/edit_profile.dart';
import '../../deaf/feauter/profile/views/profile_data_view.dart';
import '../../deaf/feauter/profile/views/profile_view.dart';

abstract class AppRouter {
  //  GoRouter.of(context).push('');
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/speechtotext',
        builder: (context, state) => MyApp(),
      ),
      GoRoute(
        path: '/texttospeech',
        builder: (context, state) => LanguageSelectionPage(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignView(),
      ),
      GoRoute(
        path: '/loginview',
        builder: (context, state) => const LoginView(),
      ),

      ///Check isVolunteer Example
      GoRoute(
        path: '/featuredview',
        builder: (context, state) =>
            AppVars.isVolunteer ? const FeaturedView() : const FeaturedView(),
      ),

      // GoRoute(
      //   //path: '/featurevoltner',
      //   path: '/',
      //   builder: (context, state) => const FeatureVoltnerView(),
      // ),
      GoRoute(
        path: '/transformationview',
        builder: (context, state) => const TransformationView(),
      ),

      GoRoute(
        path: ProfileView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<FriendsCubit>(),
          child: const ProfileView(),
        ),
      ),
      GoRoute(
        path: SearchFriendView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<FriendsCubit>()
            ..getMyFriends()
            ..getMyAddFriendRequests(),
          child: const SearchFriendView(),
        ),
      ),
      GoRoute(
        path: MyFriendsView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<FriendsCubit>()..getMyFriends(),
          child: const MyFriendsView(),
        ),
      ),
      GoRoute(
        path: FriendRequestView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<FriendsCubit>()..getMyAddFriendRequests(),
          child: const FriendRequestView(),
        ),
      ),
      GoRoute(
        path: ProfileDataView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<ProfileCubit>()..getProfile(),
          child: const ProfileDataView(),
        ),
      ),
      GoRoute(
        path: EnterProfileView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<ProfileCubit>()..getProfile(isForEdit: true),
          child: const EnterProfileView(),
        ),
      ),
      GoRoute(
        path: ResetPasswordView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<AuthCubit>(),
          child: const ResetPasswordView(),
        ),
      ),
      GoRoute(
        path: ChangePasswordView.path,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<AuthCubit>(),
          child: const ChangePasswordView(),
        ),
      ),
      GoRoute(
        path: InternetConnectionScreen.path,
        builder: (context, state) => const InternetConnectionScreen(),
      ),
      GoRoute(
        path: Introduction1Screen.path,
        builder: (context, state) => const Introduction1Screen(),
      ),
      GoRoute(
        path: Introduction2Screen.path,
        builder: (context, state) => const Introduction2Screen(),
      ),
      GoRoute(
        path: Introduction3Screen.path,
        builder: (context, state) => const Introduction3Screen(),
      ),
    ],
  );
}
