import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/bvn_response/bvn_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/me_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/dto/nin_response/nin_response.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class AuthPreferences {
  AuthPreferences();

  String get accessToken => app<PreferenceService>().getString('token', '');

  set accessToken(String value) =>
      app<PreferenceService>().setString('token', value);

  String get idToken => app<PreferenceService>().getString('id_token', '');

  set idToken(String value) =>
      app<PreferenceService>().setString('id_token', value);

  int get expirationDuration =>
      app<PreferenceService>().getInt('expires_in', 0);

  set expirationDuration(int value) =>
      app<PreferenceService>().setInt('expires_in', value);

  String get refreshToken =>
      app<PreferenceService>().getString('refresh_token', '');

  set refreshToken(String value) =>
      app<PreferenceService>().setString('refresh_token', value);

  String get userId => app<PreferenceService>().getString('user_id', '');

  set userId(String value) =>
      app<PreferenceService>().setString('user_id', value);

  String get otpId => app<PreferenceService>().getString('otp_id', '');

  set otpId(String value) =>
      app<PreferenceService>().setString('otp_id', value);

  String get emailAddress =>
      app<PreferenceService>().getString('email_address', '');

  set emailAddress(String value) =>
      app<PreferenceService>().setString('email_address', value);

  String get cardNumber =>
      app<PreferenceService>().getString('card_number', '');

  set cardNumber(String value) =>
      app<PreferenceService>().setString('card_number', value);

  String get cardPan =>
      app<PreferenceService>().getString('card_pan', '');

  set cardPan(String value) =>
      app<PreferenceService>().setString('card_pan', value);

  String get cardId => app<PreferenceService>().getString('card_id', '');

  set cardId(String value) =>
      app<PreferenceService>().setString('card_id', value);

  String get sessionId => app<PreferenceService>().getString('session_id', '');

  set sessionId(String value) =>
      app<PreferenceService>().setString('session_id', value);

  String get fullName => app<PreferenceService>().getString('full_name', '');

  set fullName(String value) =>
      app<PreferenceService>().setString('full_name', value);

  String get gender => app<PreferenceService>().getString('gender', '');

  set gender(String value) =>
      app<PreferenceService>().setString('gender', value);

  String get bvn => app<PreferenceService>().getString('bvn', '');

  set bvn(String value) => app<PreferenceService>().setString('bvn', value);

  String get nin => app<PreferenceService>().getString('nin', '');

  set nin(String value) => app<PreferenceService>().setString('nin', value);

  int get accountProfileId =>
      app<PreferenceService>().getInt('account_profile_id', 0);

  set accountProfileId(int value) =>
      app<PreferenceService>().setInt('account_profile_id', value);

  String get username => app<PreferenceService>().getString('username', '');

  set username(String value) =>
      app<PreferenceService>().setString('username', value);

  String get password =>
      app<PreferenceService>().getString('password', '').decrypt;

  set password(String value) =>
      app<PreferenceService>().setString('password', value.encrypt);

  String get phoneNumber =>
      app<PreferenceService>().getString('phone_number', '');

  set phoneNumber(String value) =>
      app<PreferenceService>().setString('phone_number', value);

  String get jsonUser => app<PreferenceService>().getString('userAccount', '');

  UserAccount? get userAccount {
    return jsonUser.isNotEmpty ? UserAccount.fromJson(jsonUser) : null;
  }

  set userAccount(UserAccount? value) {
    app<PreferenceService>().setString('userAccount', value?.toJson() ?? "");
  }

  String get ninData => app<PreferenceService>().getString('ninAccount', '');

  NinData? get ninAccount {
    return jsonUser.isNotEmpty ? NinData.fromRawJson(ninData) : null;
  }

  set ninAccount(NinData? value) {
    app<PreferenceService>().setString('ninAccount', value?.toRawJson() ?? "");
  }

  String get bvnData => app<PreferenceService>().getString('bvnAccount', '');

  BvnData? get bvnAccount {
    return jsonUser.isNotEmpty ? BvnData.fromRawJson(bvnData) : null;
  }

  set bvnAccount(BvnData? value) {
    app<PreferenceService>().setString('bvnAccount', value?.toRawJson() ?? "");
  }

  void clearAppPref() {
    app<PreferenceService>().clear();
  }
}
