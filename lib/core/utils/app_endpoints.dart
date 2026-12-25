abstract class AppEndpoints {
  static const baseUrl = "http://deafsaver.pythonanywhere.com";

  static const register = "$baseUrl/accounts/api/register";
  static const login = "$baseUrl/accounts/api/login/";
  static const resetPassword = "$baseUrl/accounts/api/password_reset";
  static const logout = "$baseUrl/accounts/log_out";
  static String searchOnFriends(String name) =>
      "$baseUrl/api/search_name/$name";
  static String sendFriendRequest(String name) =>
      "$baseUrl/api/send_request/$name";
  static String getMyFriends(String name) =>
      "$baseUrl/api/my-friend-list/$name";
  static String getProfile(String name) =>
      "$baseUrl/accounts/api/profile/$name";
  static String editProfile(String name) =>
      "$baseUrl/accounts/api/profile/$name/editprofile";
  static String showFriendRequests(String name) =>
      "$baseUrl/api/friend_request/$name";
  static String confirmFriendRequest(String name) =>
      "$baseUrl/accecpt_friend_request/$name";
  static String removeFriendRequest(String name) =>
      "$baseUrl/remove-friend-request/$name";
  static String changePassword(String name) =>
      "$baseUrl/accounts/api/change-password/$name";
}
