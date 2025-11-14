import 'dart:convert';

import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class UserAccount {
  String? accessToken;
  String? refreshToken;
  String? createdAt;
  String? updatedAt;
  bool? isActive;
  String? type;
  bool? idStatus;
  String? id;
  String? emailAddress;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? userCode;
  String? deletedAt;
  String? middleName;
  String? qrCode;
  String? sex;
  String? otpId;
  String? otp;

  UserAccount({
    this.accessToken,
    this.refreshToken,
    this.createdAt,
    this.updatedAt,
    this.isActive,
    this.type,
    this.idStatus,
    this.id,
    this.emailAddress,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.userCode,
    this.deletedAt,
    this.middleName,
    this.qrCode,
    this.sex,
    this.otpId,
    this.otp,
  });

  String get fullName => "${firstName.value} ${lastName.value}";

  @override
  String toString() {
    return 'Data(id: $id, createdAt: $createdAt, lastName: $lastName, firstName: $firstName, email: $emailAddress, $phoneNumber, isActive: $isActive, token: $accessToken,  refreshToken: $refreshToken)';
  }

  factory UserAccount.fromMap(Map<String, dynamic> data) => UserAccount(
        accessToken: data["accessToken"] as String?,
        refreshToken: data["refreshToken"] as String?,
        createdAt: data["createdAt"] as String?,
        updatedAt: data["updatedAt"] as String?,
        isActive: data["isActive"] as bool?,
        type: data["type"] as String?,
        idStatus: data["idStatus"] as bool?,
        id: data["id"] as String?,
        emailAddress: data["emailAddress"] as String?,
        firstName: data["firstName"] as String?,
        lastName: data["lastName"] as String?,
        phoneNumber: data["phoneNumber"] as String?,
        userCode: data["userCode"] as String?,
        deletedAt: data["deletedAt"] as String?,
        middleName: data["middleName"] as String?,
        qrCode: data["qrCode"] as String?,
        sex: data["sex"] as String?,
        otpId: data["otpId"] as String?,
        otp: data["otp"] as String?,
      );

  Map<String, dynamic> toMap() => {
        "accessToken": accessToken,
        "refreshToken": refreshToken,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "isActive": isActive,
        "type": type,
        "idStatus": idStatus,
        "id": id,
        "emailAddress": emailAddress,
        "firstName": firstName,
        "lastName": lastName,
        "phoneNumber": phoneNumber,
        "userCode": userCode,
        "deletedAt": deletedAt,
        "middleName": middleName,
        "qrCode": qrCode,
        "sex": sex,
        "otpId": otpId,
        "otp": otp,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [UserAccount].
  factory UserAccount.fromJson(String data) {
    return UserAccount.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [UserAccount] to a JSON string.
  String toJson() => json.encode(toMap());

  UserAccount copyWith({
    String? accessToken,
    String? refreshToken,
    String? createdAt,
    String? updatedAt,
    bool? isActive,
    String? type,
    bool? idStatus,
    String? id,
    String? emailAddress,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? userCode,
    dynamic deletedAt,
    dynamic middleName,
    dynamic qrCode,
    dynamic sex,
    String? otpId,
    String? otp,
  }) {
    return UserAccount(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      type: type ?? this.type,
      idStatus: idStatus ?? this.idStatus,
      id: id ?? this.id,
      emailAddress: emailAddress ?? this.emailAddress,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      userCode: userCode ?? this.userCode,
      deletedAt: deletedAt ?? this.deletedAt,
      middleName: middleName ?? this.middleName,
      qrCode: qrCode ?? this.qrCode,
      sex: sex ?? this.sex,
      otpId: otpId ?? this.otpId,
      otp: otp ?? this.otp,
    );
  }
}

class UserData {
  String? accessToken;
  String? refreshToken;
  String? email;
  String? userId;
  String? type;
  String? fullName;
  String? gender;
  String? phoneNumber;
  bool? emailVerified;
  bool? phoneNumberVerified;

  UserData({
    this.accessToken,
    this.refreshToken,
    this.email,
    this.userId,
    this.type,
    this.gender,
    this.fullName,
    this.phoneNumber,
    this.emailVerified,
    this.phoneNumberVerified,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        accessToken: json["accessToken"] ?? "",
        refreshToken: json["refreshToken"] ?? "",
        email: json["email"] ?? "",
        userId: json["userId"] ?? "",
        type: json["type"] ?? "",
        gender: json["type"] ?? "",
        phoneNumber: json["phoneNumber"] ?? "",
        fullName: json["fullName"] ?? "",
        emailVerified: json["emailVerified"] ?? false,
        phoneNumberVerified: json["phoneNumberVerified"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "accessToken": accessToken,
        "refreshToken": refreshToken,
        "email": email,
        "userId": userId,
        "type": type,
        "gender": gender,
        "phoneNumber": phoneNumber,
        "fullName": fullName,
        "emailVerified": emailVerified,
        "phoneNumberVerified": phoneNumberVerified,
      };
}
