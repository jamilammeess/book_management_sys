class AppLink {
  // static const String server = "http://10.0.2.2:8000/api";
  static const String server = "http://127.0.0.1:8000/api";

  // static const String server = "http://192.168.43.77:8000/api";

  // static const String images = "http://10.0.2.2:8000/api";
  // static const String favoriteImages = "$images/Location";

  //------------------------------------auth-----------------------------------
  static const String register = "$server/register";
  static const String veryfiCodeSignup = "$server/verifyRegisterOtp";
  static const String login = "$server/login";
  static const String logOut = "$server/Auth/logout";

  //------------------------------------forget password
  static const String checkEmail = "$server/forgotPassword";
  static const String verifyForgetPassword = "$server/verifyOtp";
  static const String changePassword = "$server/resetPassword";

  //-----------------------------------complaints
  static const String addComplaints = "$server/create/complaints";
  static const String showComplaints = "$server/complaints/citizen/";
  static const String editComplaints = "$server/complaints/citizen/update";

  //-------------------------------------notification
  static const String notification = "$server/notifications";

  //------------------------------notes
  static const String notes = "$server/get/citizen/note/";

  //----------------------------------profile---------------------------------

  static const String getProfileInfo = "$server/Account/getMyProfile";
  static const String postProfileInfo = "$server/Account/change-email/request";

  //-------------------------------------------------------
  static const String showCompany = "$server/Order/getAllService";
  static const String showBunchById = "$server/Order/getBunchByIdService";
  static const String addOrder = "$server/Order/addOrder";
  static const String showCurrentOrder = "$server/Order/getAllOrderPending";
  static const String showDoneOrder = "$server/Order/getAllOrderFinished";
  static const String updateOrder = "$server/Order/updateOrder";
  static const String deleteOrder = "$server/Order/deleteOrder";
}
