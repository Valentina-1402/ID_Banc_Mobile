import 'package:id_banc_mobile/core/dto/login_response/me_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/dto/signup_response/signup_response.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';

abstract class AuthenticationServiceContract {
  Future<SignupResponse> register(RegisterRequest registerRequest);

  Future<bool> verifyOtp(VerifyEmailRequest request);

  Future<void> resendEmailVerification(String emailAddress, String phoneNumber);

  Future<MeResponse> me();

  Future<LoginResponse> login(LoginRequest loginRequest);

  // Future<List<AccountProfile>> getAccountProfile();
  logout();
}
