import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';

class SignupResponse extends Equatable {
  final UserAccount? data;
  final String? message;
  final int? statusCode;

  const SignupResponse({this.data, this.message, this.statusCode});

  factory SignupResponse.fromMap(Map<String, dynamic> data) {
    return SignupResponse(
      data: data['data'] == null
          ? null
          : UserAccount.fromMap(data['data'] as Map<String, dynamic>),
      message: data['message'] as String?,
      statusCode: data['statusCode'] as int?,
    );
  }

  Map<String, dynamic> toMap() => {
        'data': data?.toMap(),
        'message': message,
        'statusCode': statusCode,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [SignupResponse].
  factory SignupResponse.fromJson(String data) {
    return SignupResponse.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [SignupResponse] to a JSON string.
  String toJson() => json.encode(toMap());

  SignupResponse copyWith({
    UserAccount? data,
    String? message,
    int? statusCode,
  }) {
    return SignupResponse(
      data: data ?? this.data,
      message: message ?? this.message,
      statusCode: statusCode ?? this.statusCode,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [data, message, statusCode];
}

class LoginResponse {
  UserData? data;
  int? statusCode;
  String? message;

  LoginResponse({
    this.data,
    this.statusCode,
    this.message,
  });

  factory LoginResponse.fromRawJson(String str) =>
      LoginResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoginResponse.fromJson(Map<String, dynamic> data) => LoginResponse(
        data: data['data'] == null
            ? null
            : UserData.fromJson(data['data'] as Map<String, dynamic>),
        statusCode: data["statusCode"],
        message: data["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class ResetPasswordCodeRes {
  OtpId? data;
  int? statusCode;
  String? message;

  ResetPasswordCodeRes({
    this.data,
    this.statusCode,
    this.message,
  });

  factory ResetPasswordCodeRes.fromJson(Map<String, dynamic> json) =>
      ResetPasswordCodeRes(
        data: json["data"] == null ? null : OtpId.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class OtpId {
  String? id;

  OtpId({
    this.id,
  });

  factory OtpId.fromJson(Map<String, dynamic> json) => OtpId(
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };
}

class OtpIdentifier {
  OtpIdentifierData data;
  int statusCode;
  String message;

  OtpIdentifier({
    required this.data,
    required this.statusCode,
    required this.message,
  });

  factory OtpIdentifier.fromJson(Map<String, dynamic> json) => OtpIdentifier(
        data: OtpIdentifierData.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class OtpIdentifierData {
  String id;

  OtpIdentifierData({
    required this.id,
  });

  factory OtpIdentifierData.fromJson(Map<String, dynamic> json) =>
      OtpIdentifierData(
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
      };
}
