import 'package:equatable/equatable.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class LoginRequest extends Equatable {
  String? email;
  String? phone;
  String? password;

  LoginRequest({
    this.email,
    this.phone,
    this.password,
  });

  Map<String, dynamic> toJson() {
    final body = {
      "email": email,
      "password": password,
    };
    return body;
  }

  @override
  List<Object?> get props => [email, password];
}

class RegisterRequest {
  String? emailAddress;
  String? phoneNumber;
  String? password;
  String? firstName;
  String? lastName;

  RegisterRequest({
    this.emailAddress,
    this.phoneNumber,
    this.password,
    this.firstName,
    this.lastName,
  });

  Map<String, dynamic> toJson() {
    final body = {
      "emailAddress": emailAddress,
      "phoneNumber": phoneNumber,
      "password": password,
      "firstName": firstName,
      "lastName": lastName,
    };
    return body;
  }
}

class ForgetPasswordReq {
  String? emailAddress;
  String? oldPassword;
  String? newPassword;

  ForgetPasswordReq({
    this.emailAddress,
    this.oldPassword,
    this.newPassword,
  });

  Map<String, dynamic> toJson() {
    final body = {
      "emailAddress": emailAddress,
      "newPassword": newPassword,
      "oldPassword": oldPassword,
    };
    return body;
  }
}

class ConfirmOtpReq {
  String? emailAddress;
  String? newPassword;
  String? otpIdentifier;
  String? otpCode;

  ConfirmOtpReq({
    this.emailAddress,
    this.otpIdentifier,
    this.newPassword,
    this.otpCode,
  });

  Map<String, dynamic> toJson() {
    final body = {
      "emailAddress": emailAddress,
      "newPassword": newPassword,
      "otpIdentifier": otpIdentifier,
      "otpCode": otpCode,
    };
    return body;
  }
}

class SetUserPinReq {
  String? cardId;
  String? pin;
  String? otpIdentifier;
  String? otpCode;

  SetUserPinReq({
    this.cardId,
    this.otpIdentifier,
    this.pin,
    this.otpCode,
  });

  Map<String, dynamic> toJson() {
    final body = {
      "pin": pin,
      "cardId": cardId,
      "otpIdentifier": otpIdentifier,
      "otpCode": otpCode,
    };
    return body;
  }
}

class VerifyEmailRequest extends Equatable {
  final String id;
  final String otpCode;

  const VerifyEmailRequest({required this.otpCode, required this.id});

  Map<String, dynamic> toJson() => {
        "otpCode": otpCode,
        "id": id,
      };

  @override
  List<Object?> get props => [otpCode, id];
}

class ActivateAccountInput {
  final String? emailAddress;
  final String? otpIdentifier;
  final String otpCode;
  final String newPassword;

  ActivateAccountInput(
      {this.emailAddress,
      this.otpIdentifier,
      required this.newPassword,
      required this.otpCode});

  Map<String, dynamic> toJson() {
    final body = {
      "emailAddress": emailAddress,
      "newPassword": newPassword,
      "otpIdentifier": otpIdentifier,
      "otpCode": otpCode,
    };
    return body;
  }
}
