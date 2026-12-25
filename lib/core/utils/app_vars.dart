
import 'package:grad/config/service_locator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppVars{
  static bool get isVolunteer=>  sl<SharedPreferences>().getBool("isVolunteer")??false;
  static String get token=>  sl<SharedPreferences>().getString("token")??"";
}