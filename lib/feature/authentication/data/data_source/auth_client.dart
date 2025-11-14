import 'dart:io';

import 'package:id_banc_mobile/core/api/services/authentication_service.dart';
import 'package:id_banc_mobile/core/dto/bvn_response/bvn_response.dart';
import 'package:id_banc_mobile/core/dto/liveness_response/liveness_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/me_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/dto/nin_response/nin_response.dart';
import 'package:id_banc_mobile/core/dto/signup_response/signup_response.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:image_cropper/image_cropper.dart';

class AuthenticationClient {
  AuthenticationService authService;

  AuthenticationClient(this.authService);

  Future<SignupResponse> signUp(RegisterRequest request) async {
    try {
      final response = await authService.register(request);

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<LoginResponse> signIn(LoginRequest request) async {
    try {
      return await authService.login(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<MeResponse> authUser() async {
    try {
      return await authService.me();
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> verifyOtp(VerifyEmailRequest request) async {
    try {
      return await authService.verifyOtp(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> requestOTP(String bvn, String customerReference) {
    try {
      return authService.requestOTP(bvn, customerReference);
    } catch (e) {
      rethrow;
    }
  }

  Future<BvnResponse> verifyBvn(String bvn, String customerReference) {
    try {
      return authService.verifyBvn(bvn, customerReference);
    } catch (e) {
      rethrow;
    }
  }

  Future<BvnResponses> verifyBvnOtp(
      String bvn, String customerReference, String sessionId, String otp) {
    try {
      return authService.verifyBvnOtp(bvn, customerReference, sessionId, otp);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> resendVerificationEmail(
      String emailAddress, String phoneNumber) async {
    try {
      return await authService.resendEmailVerification(
          emailAddress, phoneNumber);
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> requestPasswordReset(String email) async {
    try {
      return await authService.requestPasswordReset(email);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> setNewPassword(ForgetPasswordReq forgetPasswordReq) async {
    try {
      return await authService.setNewPassword(forgetPasswordReq);
    } catch (e) {
      rethrow;
    }
  }

  Future<ResetPasswordCodeRes> sendResetOtp(String email) async {
    try {
      return await authService.sendResetOtp(email);
    } catch (e) {
      rethrow;
    }
  }

  Future<OtpIdentifier> activateAccount(String email) async {
    try {
      return await authService.activateAccount(email);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> confirmResetOtp(ConfirmOtpReq confirmOtpReql) async {
    try {
      return await authService.confirmResetOtp(confirmOtpReql);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> verifyActivateAccount(ActivateAccountInput activateAccountInput) async {
    try {
      return await authService.verifyActivateAccount(activateAccountInput);
    } catch (e) {
      rethrow;
    }
  }

  // Future<KycProfile> uploadAddressDocument({required File docImage}) {
  //   try {
  //     return authService.uploadAddressDocument(docImage: docImage);
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  Future<LivenessResponse> livenessCheck(
      {required String image, required String customerReference}) {
    try {
      return authService.livenessCheck(
          image: image, customerReference: customerReference);
    } catch (e) {
      rethrow;
    }
  }

  Future<NinResponse> registerNin(String nin, String customerReference) {
    try {
      return authService.registerNin(nin, customerReference);
    } catch (e) {
      rethrow;
    }
  }
}
