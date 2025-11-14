class Endpoints {
  ///
  /// AUTHENTICATIONS
  ///
  ///
  static const String me = "auth/me";
  static const String login = "auth/login";
  static const String googleLogin = "social/google";
  static const String appleLogin = "social/apple";
  static const String register = "auth/signup";
  static const String linkPhone = "phone-number/link";

  static const String verifyPhone = "phone-number/verify/send";
  static const String confirmPhone = "phone-number/verify/confirm";
  static const String currentUser = "/auth/me";
  static const String requestPasswordReset = "password/reset";
  static const String confirmResetPassword = "auth/password/update";

  static const String passwordResetOtp = "auth/password/reset/otp";

  static const String activateAccount =
      "app/revstack/organization/open/customer/reset-password/send/otp";

  static const String confirmResetOtp = "auth/password/reset";

  static const String verifyActivateAccount =
      "app/revstack/organization/open/customer/complete-password-reset";

  static const String docUpload = "document-upload";

  static const String vninVerification = "documents-verifications/vnin/seamfix";

  static const String livenessCheck =
      "documents-verifications/livenes-check/seamfix";

  static const String customerId = "app/customer/register/customer";

  static const String chargeCard = "app/payed-pos/nfc/charge";

  static const String resendVerificationCode = "auth/otp/resend";
  static const String logout = "logout";
  static const String verifyOtp = "auth/otp/verify";
  static const String refreshToken = "refresh-token";
  static const String changePassword = "password/update";
  static const String updateAddress = "profile/address";

  static const String freezeCard = "app/customer/wallet/status/activity";

  static const String setUserPin = "app/customer/reset/pin/complete";

  static const String sessionId = "wallet-providers/transaction-session/generate";

  ///
  /// NOTIFICATIONS
  ///

  static const String notifications = "notifications";
  static const String unreadNotifications = "unread-notifications";

  static const String conversations = "conversations/org/filter/category";

  static String notificationById(String notificationID) {
    return "notifications/$notificationID";
  }

  static String setCardPin(String cardId) {
    return "app/customer/reset/pin/initate//$cardId";
  }

  static String notificationSettings(String profileId) {
    return "accounts/$profileId/notification-settings";
  }

  static String orgCardScheme(String cardNumber) {
    return "cards/card-scheme/info/$cardNumber";
  }

  static String customerCardTransaction(String userId, String cardId) {
    return "app/customer/wallet/transactions/$userId/$cardId";
  }

  static String notification(String userId) {
    return "notifications/user/$userId";
  }

  static String allCustomerCards(String ownerId) {
    return "cards/nfc-info/list-user-cards/$ownerId";
  }

  static const String bvnSeam = "documents-verifications/bvn/seamfix";

  static const String bvnIntiate = "bvn-verification/initiate";
  static const String bvnOtp = "bvn-verification/send-code";
  static const String bvnVerify = "bvn-verification/verify";
}
//  id: "5cff9047-ed37-4fb2-8629-4925adb88ece",
// flutter: ║             email: "ayobamiarafat09@gmail.com",
// flutter: ║             firstName: "Arafah",
// flutter: ║             lastName: "Ogunfemi",
// flutter: ║             phoneNumber: null,
// flutter: ║             isActive: false,
// flutter: ║             lastLogin: "2023-11-12T16:46:52.672Z",
// flutter: ║             createdAt: "2023-11-09T11:30:22.015Z",
// flutter: ║             updatedAt: "2023-11-12T16:16:45.267Z"
// flutter: ║        }
