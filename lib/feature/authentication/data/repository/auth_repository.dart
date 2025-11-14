import 'dart:io';

import 'package:id_banc_mobile/core/dto/bvn_response/bvn_response.dart';
import 'package:id_banc_mobile/core/dto/liveness_response/liveness_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/me_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/dto/nin_response/nin_response.dart';
import 'package:id_banc_mobile/core/dto/signup_response/signup_response.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/feature/authentication/data/data_source/auth_client.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:image_cropper/image_cropper.dart';

class AuthenticationRepository {
  final AuthenticationClient client;

  AuthenticationRepository(this.client);

  Future<SignupResponse> register(RegisterRequest request) async {
    try {
      return client.signUp(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> verify(VerifyEmailRequest request) async {
    try {
      return client.verifyOtp(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> resendVerificationEmail(
      String emailAddress, String phoneNumber) async {
    try {
      return client.resendVerificationEmail(emailAddress, phoneNumber);
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      return client.signIn(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> requestOTP(String bvn, String customerReference) {
    try {
      return client.requestOTP(bvn, customerReference);
    } catch (_) {
      rethrow;
    }
  }

  Future<BvnResponse> verifyBvn(String bvn, String customerReference) {
    try {
      return client.verifyBvn(bvn, customerReference);
    } catch (_) {
      rethrow;
    }
  }

  Future<BvnResponses> verifyBvnOtp(
      String bvn, String customerReference, String sessionId, String otp) {
    try {
      return client.verifyBvnOtp(bvn, customerReference, sessionId, otp);
    } catch (_) {
      rethrow;
    }
  }

  Future<MeResponse> authUser() async {
    try {
      return client.authUser();
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      return client.requestPasswordReset(email);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> newPassword(ForgetPasswordReq forgetPasswordReq) async {
    try {
      return client.setNewPassword(forgetPasswordReq);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResetPasswordCodeRes> sendResetOtp(String email) async {
    try {
      return client.sendResetOtp(email);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> confirmResetOtp(ConfirmOtpReq confirmOtpReq) async {
    try {
      return client.confirmResetOtp(confirmOtpReq);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> verifyActivateAccount(ActivateAccountInput activateAccountInput) async {
    try {
      return client.verifyActivateAccount(activateAccountInput);
    } catch (e) {
      rethrow;
    }
  }

  Future<OtpIdentifier> activateAccount(String email) async {
    try {
      return client.activateAccount(email);
    } catch (e) {
      rethrow;
    }
  }

  // Future<KycProfile> uploadAddressDocument({required File docImage}) {
  //   try {
  //     return client.uploadAddressDocument(docImage: docImage);
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<LivenessResponse> livenessCheck(
      {required String image, required String customerReference}) {
    try {
      return client.livenessCheck(
          image: image, customerReference: customerReference);
    } catch (e) {
      rethrow;
    }
  }

  Future<NinResponse> registerNin(String nin, String customerReference) {
    try {
      return client.registerNin(nin, customerReference);
    } catch (_) {
      rethrow;
    }
  }
}
