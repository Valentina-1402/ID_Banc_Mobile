import 'dart:async';
import 'dart:convert';
// import 'dart:html';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:id_banc_mobile/core/api/api_manager.dart';
import 'package:id_banc_mobile/core/api/contracts/authentication_service_contract.dart';
import 'package:id_banc_mobile/core/api/endpoints.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/bvn_response/bvn_response.dart';
import 'package:id_banc_mobile/core/dto/liveness_response/liveness_response.dart';
// import 'package:id_banc_mobile/core/dto/login_response/kyc_profile.dart';
import 'package:id_banc_mobile/core/dto/login_response/me_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/dto/nin_response/nin_response.dart';
import 'package:id_banc_mobile/core/dto/signup_response/signup_response.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:logger/logger.dart';

Logger _log = Logger();

class AuthenticationService
    with AppLogger
    implements AuthenticationServiceContract {
  final ApiManager apiManager;

  AuthenticationService(this.apiManager);

  @override
  Future<MeResponse> me() async {
    try {
      final completer = Completer<MeResponse>();
      final response = await apiManager.get(Endpoints.me);
      final meResponse = MeResponse.fromJson(response['data']);
      completer.complete(meResponse);
      return completer.future;
    } catch (e) {
      _log.i(e);
      rethrow;
    }
  }

  @override
  Future<LoginResponse> login(LoginRequest loginRequest) async {
    try {
      final response = await apiManager.post(
        Endpoints.login,
        body: loginRequest.toJson(),
      );
      final userAccount = LoginResponse.fromJson(response['data']);
      return userAccount;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<SignupResponse> register(RegisterRequest registerRequest) async {
    try {
      final response = await apiManager.post(
        Endpoints.register,
        body: registerRequest.toJson(),
      );
      return SignupResponse.fromMap(response['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> requestOTP(String bvn, String customerReference) async {
    try {
      final response = await apiManager.post(
        Endpoints.bvnOtp,
        body: {
          "customerReference": customerReference,
          "bvn": bvn,
        },
      );

      final res = response['data']["success"];
      return res;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<BvnResponse> verifyBvn(String bvn, String customerReference) async {
    try {
      final response = await apiManager.post(
        Endpoints.bvnSeam,
        body: {
          "customerReference": customerReference,
          "bvn": bvn,
        },
      );

      final option = BvnResponse.fromJson(response["data"]);
      return option;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<BvnResponses> verifyBvnOtp(String bvn, String customerReference,
      String sessionId, String otp) async {
    try {
      final response = await apiManager.post(
        Endpoints.bvnVerify,
        body: {
          "customerReference": customerReference,
          "bvn": bvn,
          "xSessionId": sessionId,
          "otp": otp
        },
      );

      final option = BvnResponses.fromJson(response["data"]);
      return option;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> verifyOtp(VerifyEmailRequest request) async {
    try {
      final response = await apiManager.post(
        Endpoints.verifyOtp,
        body: request.toJson(),
      );
      return response['data']['success'] ?? false;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> resendEmailVerification(
      String emailAddress, String phoneNumber) async {
    try {
      final response = await apiManager.post(
        Endpoints.resendVerificationCode,
        body: {"emailAddress": emailAddress, "phoneNumber": phoneNumber},
      );
      return response['status'];
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> requestPasswordReset(String email) async {
    try {
      final response = await apiManager.post(
        Endpoints.requestPasswordReset,
        body: {"email": email},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> setNewPassword(ForgetPasswordReq forgetPasswordReq) async {
    try {
      final response = await apiManager.post(
        Endpoints.confirmResetPassword,
        body: forgetPasswordReq.toJson(),
      );
      return response['data']['success'] ?? false;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ResetPasswordCodeRes> sendResetOtp(String email) async {
    try {
      final response = await apiManager.post(
        Endpoints.passwordResetOtp,
        body: {"emailAddress": email},
      );
      return ResetPasswordCodeRes.fromJson(response["data"]);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<OtpIdentifier> activateAccount(String email) async {
    try {
      final response = await apiManager.post(
        Endpoints.activateAccount,
        body: {
          "emailAddress": email,
          "phoneNumber": "",
        },
      );
      return OtpIdentifier.fromJson(response["data"]);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> confirmResetOtp(ConfirmOtpReq confirmOtpReql) async {
    try {
      final response = await apiManager.post(
        Endpoints.confirmResetOtp,
        body: confirmOtpReql.toJson(),
      );
      return response['data']['success'] ?? false;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> verifyActivateAccount(
      ActivateAccountInput activateAccountInput) async {
    try {
      final response = await apiManager.post(
        Endpoints.verifyActivateAccount,
        body: activateAccountInput.toJson(),
      );
      return response['data']['success'] ?? false;
    } catch (e) {
      rethrow;
    }
  }

  // @override
  // Future<KycProfile> uploadAddressDocument({required File docImage}) async {
  //   try {
  //     final formData = FormData.fromMap(
  //       {
  //         "file": await MultipartFile.fromFile(docImage.path,
  //             filename: docImage.name),
  //       },
  //     );

  //     final response =
  //         await apiManager.post(Endpoints.docUpload, body: formData);

  //     return KycProfile.fromJson(response["data"]["data"]);
  //   } catch (_) {
  //     rethrow;
  //   }
  // }

  @override
  Future<LivenessResponse> livenessCheck(
      {required String image, required String customerReference}) async {
    try {
      final response = await apiManager.post(
        Endpoints.livenessCheck,
        body: {
          "customerReference": customerReference,
          "base64Image":
              "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/$image",
        },
      );

      return LivenessResponse.fromJson(response["data"]);
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<NinResponse> registerNin(String nin, String customerReference) async {
    try {
      final response = await apiManager.post(
        Endpoints.vninVerification,
        body: {
          "customerReference": customerReference,
          "vnin": nin,
        },
      );

      return NinResponse.fromJson(response['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<UserAccount> currentUser() async {
    final response = await apiManager.get(Endpoints.currentUser);
    final apiResponse = UserAccount.fromJson(response["data"]);

    return apiResponse;
  }

  @override
  logout() async {
    try {
      final response = await apiManager.post(Endpoints.logout, body: {});
      if (response['status']) {
        app<AppPreferences>().clearAppPref();
      }
    } catch (e) {
      log.i(e);
    }
  }
}
