// ignore_for_file: prefer_const_declarations

part of 'authentication_bloc.dart';

abstract class AuthenticationEvent with AppLogger {
  Future<void> handle(AuthenticationBloc bloc, Emitter emit);
}

class SaveNameInfo extends AuthenticationEvent {
  String firstName;
  String lastName;

  SaveNameInfo(this.firstName, this.lastName);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    var req = bloc.state.request;
    req ??= RegisterRequest();
    req
      ..firstName = firstName
      ..lastName = lastName;
    emit(bloc.state.copyWith(request: req));
  }
}

class SaveEmailAndPhone extends AuthenticationEvent {
  String emailAddress;
  String phoneNumber;

  SaveEmailAndPhone(this.emailAddress, this.phoneNumber);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    var req = bloc.state.request;
    req ??= RegisterRequest();
    req
      ..emailAddress = emailAddress
      ..phoneNumber = phoneNumber;
    emit(bloc.state.copyWith(request: req));
  }
}

class SignUpEvent extends AuthenticationEvent {
  String password;

  SignUpEvent(this.password);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final genericErrorMsg = "Error Creating account! Please try again.";
    try {
      var req = bloc.state.request;
      req!.password = password;
      emit(Authenticating(
          req: req, res: bloc.state.signupResponse, signUp: true));
      final response = await bloc.authRepository.register(req);
      final pref = app<AuthPreferences>();

      pref.userAccount = response.data;
      pref.accessToken = response.data?.accessToken ?? "";
      pref.userId = response.data!.id!;
      pref.emailAddress = response.data!.emailAddress!;
      pref.fullName = response.data!.fullName;
      pref.password = password;

      emit(SignUpSuccessful(
        requestBody: req,
        user: response.data,
        response: response,
      ));
    } on DioException catch (e) {
      emit(AuthenticationError(
        signUp: true,
        errorMessage: e.errMessage,
        req: bloc.state.request,
        res: bloc.state.signupResponse,
      ));
    } catch (e) {
      emit(AuthenticationError(
        signUp: true,
        errorMessage: genericErrorMsg,
        req: bloc.state.request,
        res: bloc.state.signupResponse,
      ));
    }
  }
}

class SaveEmailLogin extends AuthenticationEvent {
  String emailAddress;
  // String phoneNumber;

  SaveEmailLogin(this.emailAddress);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    var req = bloc.state.loginReq;
    req ??= LoginRequest();

    req.email = emailAddress;
    // ..phoneNumber = phoneNumber;
    emit(bloc.state.copyWith(loginReq: req));
  }
}

class SaveEmailForgetPassword extends AuthenticationEvent {
  String emailAddress;

  SaveEmailForgetPassword(this.emailAddress);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    var req = bloc.state.forgetReq;
    req ??= ForgetPasswordReq();

    req.emailAddress = emailAddress;
    emit(bloc.state.copyWith(forgetReq: req));
  }
}

class SignInWithBiometric extends AuthenticationEvent {
  SignInWithBiometric();

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final pref = app<AuthPreferences>();
    final email = pref.emailAddress;
    final password = pref.password;

    bloc.add(SignIn(email: email, password: password));
  }
}

class SignIn extends AuthenticationEvent {
  String? email;
  String password;
  String? phone;

  SignIn({
    this.email,
    required this.password,
    this.phone,
  });

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    var req = bloc.state.loginReq;
    final loginRes = bloc.state.loginResponse;
    final genericErrorMsg = "Error logging you in.";
    try {
      emit(Authenticating(
          loginReq: req, loginResponse: loginRes, signUp: false));
      final response = await bloc.authRepository.login(
        LoginRequest(email: email, password: password),
      );

      if (!app<AppPreferences>().hasBoarded) {
        app<AppPreferences>().hasBoarded = true;
      }

      final pref = app<AuthPreferences>();
      pref.accessToken = response.data!.accessToken.value;
      pref.refreshToken = response.data!.refreshToken.value;
      pref.userId = response.data!.userId!;
      pref.emailAddress = response.data!.email!;
      pref.fullName = response.data!.fullName!;
      pref.gender = response.data!.gender!;
      pref.password = password;
      pref.phoneNumber = response.data!.phoneNumber!;

      // final String userId;
      // userId = pref.userId;

      // final homeRes = await homeBloc?.homeRepository.fetchCustomerId(userId);

      emit(SignInSuccessful(
        loginResponse: response,
        loginReq: req,
        // cardResponse: homeRes,
        userData: response.data,
      ));
    } on DioException catch (e) {
      emit(AuthenticationError(
        loginReq: req,
        signUp: false,
        loginResponse: loginRes,
        errorMessage: e.errMessage,
      ));
    } catch (e) {
      Logger().i(e);
      emit(AuthenticationError(
        loginReq: req,
        signUp: false,
        loginResponse: loginRes,
        errorMessage: genericErrorMsg,
      ));
    }
  }
}

class VerifyEmail extends AuthenticationEvent {
  String code;

  VerifyEmail(this.code);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    var req = bloc.state.request;
    final signupRes = bloc.state.signupResponse;
    final genericErrorMsg = "Error verifying email!";
    try {
      emit(Authenticating(req: req, res: signupRes, signUp: true));
      final response = await bloc.authRepository.verify(
        VerifyEmailRequest(id: signupRes!.data!.otpId!, otpCode: code),
      );
      emit(VerifiedAuthentication(
          res: signupRes, req: req, verified: response, signUp: true));
    } on DioException catch (e) {
      emit(AuthenticationError(
        signUp: true,
        req: req,
        res: signupRes,
        errorMessage: e.errMessage,
      ));
    } catch (e) {
      emit(AuthenticationError(
        signUp: true,
        req: req,
        res: signupRes,
        errorMessage: genericErrorMsg,
      ));
    }
  }
}

class ActivateAccount extends AuthenticationEvent {
  String email;

  ActivateAccount(this.email);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final otpRes = bloc.state.otpIdentifier;
    final genericErrorMsg = "Error activating account. Please try again";
    try {
      emit(Authenticating(otpIdentifier: otpRes, signUp: false));
      final response = await bloc.authRepository.activateAccount(email);
      emit(OtpSentSuccessfully(otpIdentifier: response, signUp: false));
    } on DioException catch (e) {
      Logger().i(e);
      emit(AuthenticationError(
        signUp: false,
        otpIdentifier: otpRes,
        errorMessage: e.errMessage,
      ));
    } catch (e) {
      Logger().i(e);
      emit(AuthenticationError(
        signUp: false,
        otpIdentifier: otpRes,
        errorMessage: genericErrorMsg,
      ));
    }
  }
}

class RequestOTP extends AuthenticationEvent {
  final String? bvn;
  final String customerReference;

  RequestOTP(this.bvn, this.customerReference);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final authUser = bloc.state.userAccount;
    try {
      emit(RequestingOPT(authUser));
      final sent =
          await bloc.authRepository.requestOTP(bvn!, customerReference);
      if (sent) {
        emit(OTPRequestSuccessful(user: authUser));
      } else {
        emit(OTPRequestError(authUser, "Unable to send OTP at this time"));
      }
    } on DioException catch (e) {
      emit(OTPRequestError(authUser, e.errMessage));
    } catch (e) {
      emit(OTPRequestError(authUser, "Error processing request"));
    }
  }
}

class ResendVerificationEmail extends AuthenticationEvent {
  ResendVerificationEmail();

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    var req = bloc.state.request;
    final signupRes = bloc.state.signupResponse;
    final genericErrorMsg = "Error resending a verification email!";
    try {
      emit(ResendingOtp(req: req, res: signupRes, signUp: true));
      final response = await bloc.authRepository.resendVerificationEmail(
          req!.emailAddress.value, req.phoneNumber.value);
      emit(ResendSuccessful(
          res: signupRes, req: req, resent: response, signUp: true));
    } on DioException catch (e) {
      emit(AuthenticationError(
        signUp: true,
        req: req,
        res: signupRes,
        errorMessage: e.errMessage,
      ));
    } catch (e) {
      emit(AuthenticationError(
        signUp: true,
        req: req,
        res: signupRes,
        errorMessage: genericErrorMsg,
      ));
    }
  }
}

class ConfirmAndSetNewPassword extends AuthenticationEvent {
  String? email;
  String oldPassword;
  String newPassword;

  ConfirmAndSetNewPassword(
      {this.email, required this.oldPassword, required this.newPassword});

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final genericErrorMsg = "Error resetting password!";
    try {
      var req = bloc.state.forgetReq;
      emit(Authenticating(forgetPasswordReq: req, signUp: false));
      await bloc.authRepository.newPassword(
        ForgetPasswordReq(
            emailAddress: email,
            newPassword: newPassword,
            oldPassword: oldPassword),
      );
      // log.i(response);
      emit(PasswordResetSuccessful(req: req, signUp: false));
    } on DioException catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: e.errMessage));
    } catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: genericErrorMsg));
    }
  }
}

class SendResetPasswordOtp extends AuthenticationEvent {
  String? email;

  SendResetPasswordOtp({required this.email});

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final genericErrorMsg = "Error resetting password!";
    try {
      emit(Authenticating(signUp: false));
      final res = await bloc.authRepository.sendResetOtp(email!);
      // log.i(response);
      final pref = app<AuthPreferences>();
      pref.otpId = res.data!.id!;

      emit(PasswordResetCodeSentSuccessfully(res: res, signUp: false));
    } on DioException catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: e.errMessage));
    } catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: genericErrorMsg));
    }
  }
}

class ConfirmResetOtp extends AuthenticationEvent {
  ConfirmOtpReq? confirmOtpReq;

  ConfirmResetOtp({required this.confirmOtpReq});

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final genericErrorMsg = "Error resetting password. Please try again!";
    try {
      emit(Authenticating(signUp: false));
      final res = await bloc.authRepository.confirmResetOtp(confirmOtpReq!);
      // log.i(response);
      emit(PasswordResetSuccessful(signUp: false));
    } on DioException catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: e.errMessage));
    } catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: genericErrorMsg));
    }
  }
}

class VerifyActivateaccount extends AuthenticationEvent {
  ActivateAccountInput? activateAccountInput;

  VerifyActivateaccount({required this.activateAccountInput});

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    // final otpRes = bloc.state.otpIdentifier;
    final genericErrorMsg = "Error activating accounrt. Please try again";
    try {
      emit(Authenticating(signUp: false));
      final res = await bloc.authRepository
          .verifyActivateAccount(activateAccountInput!);
      // log.i(response);
      emit(VerifyAccountActivate(signUp: false));
    } on DioException catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: e.errMessage));
    } catch (e) {
      emit(AuthenticationError(signUp: false, errorMessage: genericErrorMsg));
    }
  }
}

class VerifyBvn extends AuthenticationEvent {
  final String bvn;
  final String customerReference;

  VerifyBvn(this.bvn, this.customerReference);
  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final authUser = bloc.state.userAccount;
    try {
      emit(VerifyingBvn(authUser));
      final res = await bloc.authRepository.verifyBvn(bvn, customerReference);

      app<AppPreferences>().hasVerifiedBvn = true;

      final pref = app<AuthPreferences>();
      pref.bvn = bvn;

      emit(CheckBvnSuccessful(user: authUser, options: res));
    } on DioException catch (e) {
      Logger().i(e);
      emit(BvnVerificationError(authUser, e.errMessage));
    } catch (e) {
      Logger().i(e);
      emit(BvnVerificationError(authUser, "Error checking BVN"));
    }
  }
}

class VerifyBvnOtp extends AuthenticationEvent {
  final String bvn;
  final String customerReference;
  final String sessionId;
  final String otp;

  VerifyBvnOtp(this.bvn, this.customerReference, this.sessionId, this.otp);
  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final authUser = bloc.state.userAccount;
    try {
      emit(VerifyingBvnOtp(authUser));
      final res = await bloc.authRepository
          .verifyBvnOtp(bvn, customerReference, sessionId, otp);

      final pref = app<AuthPreferences>();
      pref.bvnAccount = res.data;

      emit(VerifyBvnSuccessful(user: authUser, options: res));
    } on DioException catch (e) {
      emit(BvnVerificationError(authUser, e.errMessage));
    } catch (e) {
      emit(BvnVerificationError(authUser, "Error verifying BVN"));
    }
  }
}

class RegisterNIN extends AuthenticationEvent {
  final String nin;
  final String customerReference;

  RegisterNIN(this.nin, this.customerReference);
  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final authUser = bloc.state.userAccount;
    try {
      emit(VerifyingNin(authUser));
      final res = await bloc.authRepository.registerNin(nin, customerReference);

      final pref = app<AuthPreferences>();
      pref.ninAccount = res.data;

      pref.nin = nin;

      app<AppPreferences>().hasVerifiedNin = true;

      emit(VerifyNinSuccessful(user: authUser, options: res));
    } on DioException catch (e) {
      emit(NinVerificationError(authUser, e.errMessage));
    } catch (e) {
      emit(NinVerificationError(authUser, "Error verifying NIN"));
    }
  }
}

// class UploadDocument extends AuthenticationEvent {
//   final File? docImage;

//   UploadDocument(this.docImage);

//   @override
//   Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
//     final authUser = bloc.state.userAccount;
//     final genericErrorMsg = "Error uploading identity document!";
//     try {
//       emit(UploadingIdentityDocument(authUser));
//       KycProfile kycProfile;
//       kycProfile =
//           await bloc.authRepository.uploadAddressDocument(docImage: docImage!);

//       emit(IdentityDocumentUploadSuccessful(
//           user: authUser, response: kycProfile));
//     } on DioException catch (e) {
//       emit(IdentityDocumentUploadError(authUser, e.errMessage));
//     } catch (e) {
//       emit(IdentityDocumentUploadError(authUser, genericErrorMsg));
//     }
//   }
// }

class LivenessCheck extends AuthenticationEvent {
  final String image;
  final String customerReference;

  LivenessCheck(this.image, this.customerReference);

  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    final authUser = bloc.state.userAccount;
    final genericErrorMsg = "Error uploading identity document!";
    try {
      emit(LivenessChecking(authUser));
      LivenessResponse livenessResponse;
      livenessResponse = await bloc.authRepository
          .livenessCheck(image: image, customerReference: customerReference);

      emit(LivenessCheckSuccessful(user: authUser, response: livenessResponse));
    } on DioException catch (e) {
      emit(LivenessCheckError(authUser, e.errMessage));
    } catch (e) {
      emit(IdentityDocumentUploadError(authUser, genericErrorMsg));
    }
  }
}

class SignOut extends AuthenticationEvent {
  @override
  Future<void> handle(AuthenticationBloc bloc, Emitter emit) async {
    emit(UnAuthenticated());
  }
}
