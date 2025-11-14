part of 'authentication_bloc.dart';

class AuthenticationState {
  RegisterRequest? request;
  LoginRequest? loginReq;
  ForgetPasswordReq? forgetReq;
  ActivateAccountInput? activateAccountInput;
  LoginResponse? loginResponse;
  ResetPasswordCodeRes? resetPasswordCodeRes;
  NinResponse? ninResponse;
  SignupResponse? signupResponse;
  OtpIdentifier? otpIdentifier;
  CustomerCardResponse? cardResponse;
  UserAccount? userAccount;
  UserData? userData;
  bool isSignUp;

  AuthenticationState({
    this.request,
    this.signupResponse,
    this.loginReq,
    this.ninResponse,
    this.activateAccountInput,
    this.resetPasswordCodeRes,
    this.otpIdentifier,
    this.forgetReq,
    this.loginResponse,
    this.cardResponse,
    this.userAccount,
    this.userData,
    this.isSignUp = false,
  });

  AuthenticationState copyWith({
    RegisterRequest? request,
    LoginRequest? loginReq,
    ForgetPasswordReq? forgetReq,
    ActivateAccountInput? activateAccountInput,
    LoginResponse? loginResponse,
    CustomerCardResponse? cardResponse,
    NinResponse? ninResponse,
    OtpIdentifier? otpIdentifier,
    SignupResponse? signupResponse,
    ResetPasswordCodeRes? resetPasswordCodeRes,
    UserAccount? userAccount,
    UserData? userData,
    bool? isSignUp,
  }) {
    return AuthenticationState(
      request: request ?? this.request,
      signupResponse: signupResponse ?? this.signupResponse,
      userAccount: userAccount ?? this.userAccount,
      ninResponse: ninResponse ?? ninResponse,
      resetPasswordCodeRes: resetPasswordCodeRes ?? resetPasswordCodeRes,
      cardResponse: cardResponse ?? cardResponse,
      otpIdentifier: otpIdentifier ?? otpIdentifier,
      loginResponse: loginResponse ?? loginResponse,
      forgetReq: forgetReq ?? forgetReq,
      activateAccountInput: activateAccountInput ?? activateAccountInput,
      isSignUp: isSignUp ?? this.isSignUp,
    );
  }
}

class SignUpSuccessful extends AuthenticationState {
  RegisterRequest? requestBody;
  SignupResponse response;
  UserAccount? user;

  SignUpSuccessful({
    this.requestBody,
    required this.response,
    this.user,
  }) : super(request: requestBody, signupResponse: response, isSignUp: true);
}

class SignInSuccessful extends AuthenticationState {
  LoginRequest? loginReq;
  LoginResponse? loginResponse;
  CustomerCardResponse? cardResponse;
  UserData? userData;

  SignInSuccessful({
    this.loginReq,
    required this.loginResponse,
    this.cardResponse,
    this.userData,
  }) : super(
            loginReq: loginReq,
            loginResponse: loginResponse,
            cardResponse: cardResponse,
            userData: userData,
            isSignUp: false);
}

class Authenticating extends AuthenticationState {
  RegisterRequest? req;
  LoginRequest? loginReq;
  SignupResponse? res;
  ForgetPasswordReq? forgetPasswordReq;
  OtpIdentifier? otpIdentifier;
  LoginResponse? loginResponse;
  bool signUp;

  Authenticating({
    this.req,
    this.res,
    this.loginResponse,
    this.forgetPasswordReq,
    this.otpIdentifier,
    this.loginReq,
    required this.signUp,
  }) : super(
            request: req,
            signupResponse: res,
            forgetReq: forgetPasswordReq,
            otpIdentifier: otpIdentifier,
            isSignUp: signUp,
            loginResponse: loginResponse);
}

class ResendingOtp extends AuthenticationState {
  RegisterRequest? req;
  LoginRequest? loginReq;
  SignupResponse? res;
  bool signUp;

  ResendingOtp({this.req, this.res, this.loginReq, required this.signUp})
      : super(
          request: req,
          signupResponse: res,
          isSignUp: signUp,
        );
}

class AuthenticationError extends AuthenticationState {
  RegisterRequest? req;
  SignupResponse? res;
  LoginRequest? loginReq;
  LoginResponse? loginResponse;
  OtpIdentifier? otpIdentifier;
  String errorMessage;
  bool signUp;

  AuthenticationError({
    this.req,
    this.res,
    this.loginReq,
    this.loginResponse,
    this.otpIdentifier,
    required this.signUp,
    required this.errorMessage,
  }) : super(
          request: req,
          signupResponse: res,
          loginResponse: loginResponse,
          otpIdentifier: otpIdentifier,
          isSignUp: signUp,
        );
}

class VerifiedAuthentication extends AuthenticationState {
  RegisterRequest? req;
  SignupResponse? res;
  bool signUp;
  bool verified;

  VerifiedAuthentication({
    this.req,
    this.res,
    required this.signUp,
    required this.verified,
  }) : super(request: req, signupResponse: res, isSignUp: signUp);
}

class OtpSentSuccessfully extends AuthenticationState {
  OtpIdentifier? otpIdentifier;
  bool signUp;

  OtpSentSuccessfully({
    this.otpIdentifier,
    required this.signUp,
  }) : super(otpIdentifier: otpIdentifier, isSignUp: signUp);
}

class ResendSuccessful extends AuthenticationState {
  RegisterRequest? req;
  SignupResponse? res;
  bool signUp;
  bool resent;

  ResendSuccessful({
    this.req,
    this.res,
    required this.signUp,
    required this.resent,
  }) : super(request: req, signupResponse: res, isSignUp: signUp);
}

class Authenticated extends AuthenticationState {
  @override
  UserAccount? userAccount;
  UserData? userData;

  Authenticated({this.userAccount, this.userData})
      : super(isSignUp: false, userAccount: userAccount, userData: userData);
}

class SendingInvite extends AuthenticationState {
  SendingInvite() : super();
}

class VerifyingNin extends AuthenticationState {
  UserAccount? user;

  VerifyingNin(this.user) : super(userAccount: user);
}

class VerifyNinSuccessful extends AuthenticationState {
  UserAccount? user;
  NinResponse options;

  VerifyNinSuccessful({required this.user, required this.options})
      : super(userAccount: user);
}

class NinVerificationError extends AuthenticationState {
  UserAccount? user;
  String errMsg;

  NinVerificationError(this.user, this.errMsg) : super(userAccount: user);
}

class UnAuthenticated extends AuthenticationState {}

class PinSetupSuccessful extends AuthenticationState {
  RegisterRequest? req;
  SignupResponse? res;
  bool signUp;

  PinSetupSuccessful({this.req, this.res, required this.signUp})
      : super(request: req, signupResponse: res, isSignUp: signUp);
}

class VerifyingBvn extends AuthenticationState {
  UserAccount? user;

  VerifyingBvn(this.user) : super(userAccount: user);
}

class VerifyingBvnOtp extends AuthenticationState {
  UserAccount? user;

  VerifyingBvnOtp(this.user) : super(userAccount: user);
}

class BvnVerificationError extends AuthenticationState {
  UserAccount? user;
  String errMsg;

  BvnVerificationError(this.user, this.errMsg) : super(userAccount: user);
}

class CheckBvnSuccessful extends AuthenticationState {
  UserAccount? user;
  BvnResponse options;

  CheckBvnSuccessful({required this.user, required this.options})
      : super(userAccount: user);
}

class VerifyBvnSuccessful extends AuthenticationState {
  UserAccount? user;
  BvnResponses options;

  VerifyBvnSuccessful({required this.user, required this.options})
      : super(userAccount: user);
}

class RequestingOPT extends AuthenticationState {
  UserAccount? user;

  RequestingOPT(this.user) : super(userAccount: user);
}

class OTPRequestSuccessful extends AuthenticationState {
  UserAccount? user;

  OTPRequestSuccessful({required this.user}) : super(userAccount: user);
}

class UploadingIdentityDocument extends AuthenticationState {
  UserAccount? user;

  UploadingIdentityDocument(this.user) : super(userAccount: user);
}

// class IdentityDocumentUploadSuccessful extends AuthenticationState {
//   UserAccount? user;
//   KycProfile response;

//   IdentityDocumentUploadSuccessful({required this.user, required this.response})
//       : super(userAccount: user);
// }

class IdentityDocumentUploadError extends AuthenticationState {
  UserAccount? user;
  String errMsg;

  IdentityDocumentUploadError(this.user, this.errMsg)
      : super(userAccount: user);
}

class LivenessChecking extends AuthenticationState {
  UserAccount? user;

  LivenessChecking(this.user) : super(userAccount: user);
}

class LivenessCheckSuccessful extends AuthenticationState {
  UserAccount? user;
  LivenessResponse response;

  LivenessCheckSuccessful({required this.user, required this.response})
      : super(userAccount: user);
}

class LivenessCheckError extends AuthenticationState {
  UserAccount? user;
  String errMsg;

  LivenessCheckError(this.user, this.errMsg) : super(userAccount: user);
}

class OTPRequestError extends AuthenticationState {
  UserAccount? user;
  String errMsg;

  OTPRequestError(this.user, this.errMsg) : super(userAccount: user);
}

class ForgotPasswordRequestSent extends AuthenticationState {}

class PasswordResetSuccessful extends AuthenticationState {
  ForgetPasswordReq? req;
  bool signUp;

  PasswordResetSuccessful({
    this.req,
    required this.signUp,
  }) : super(forgetReq: req, isSignUp: signUp);
}

class VerifyAccountActivate extends AuthenticationState {
  ActivateAccountInput? req;
  bool signUp;

  VerifyAccountActivate({
    this.req,
    required this.signUp,
  }) : super(activateAccountInput: req, isSignUp: signUp);
}

class PasswordResetCodeSentSuccessfully extends AuthenticationState {
  ResetPasswordCodeRes? res;
  bool signUp;

  PasswordResetCodeSentSuccessfully({
    this.res,
    required this.signUp,
  }) : super(resetPasswordCodeRes: res, isSignUp: signUp);
}

class AwaitingAuthentication extends AuthenticationState {}
