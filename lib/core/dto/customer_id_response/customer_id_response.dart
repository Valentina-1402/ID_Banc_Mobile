import 'dart:convert';

class CustomerIdResponse {
  CustomerIdData? data;
  int? statusCode;
  String? message;

  CustomerIdResponse({
    this.data,
    this.statusCode,
    this.message,
  });

  factory CustomerIdResponse.fromJson(Map<String, dynamic> json) =>
      CustomerIdResponse(
        data:
            json["data"] == null ? null : CustomerIdData.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class CustomerIdData {
  String? id;
  String? accountName;
  String? accountNumber;
  String? nubanAccountNumber;

  CustomerIdData({
    this.id,
    this.accountName,
    this.accountNumber,
    this.nubanAccountNumber,
  });

  factory CustomerIdData.fromJson(Map<String, dynamic> json) => CustomerIdData(
        id: json["id"],
        accountName: json["accountName"],
        accountNumber: json["accountNumber"],
        nubanAccountNumber: json["nubanAccountNumber"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "accountName": accountName,
        "accountNumber": accountNumber,
        "nubanAccountNumber": nubanAccountNumber,
      };
}

class OrganizationInfoRes {
  OrganizationInfoData? data;
  int? statusCode;
  String? message;

  OrganizationInfoRes({
    this.data,
    this.statusCode,
    this.message,
  });

  factory OrganizationInfoRes.fromJson(Map<String, dynamic> json) =>
      OrganizationInfoRes(
        data: json["data"] == null
            ? null
            : OrganizationInfoData.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class OrganizationInfoData {
  String? scheme;
  String? description;
  String? organizationName;
  dynamic orgLogoUrl;
  String? issuerName;

  OrganizationInfoData({
    this.scheme,
    this.description,
    this.organizationName,
    this.orgLogoUrl,
    this.issuerName,
  });

  factory OrganizationInfoData.fromJson(Map<String, dynamic> json) =>
      OrganizationInfoData(
        scheme: json["scheme"],
        description: json["description"],
        organizationName: json["organizationName"],
        orgLogoUrl: json["orgLogoUrl"],
        issuerName: json["issuerName"],
      );

  Map<String, dynamic> toJson() => {
        "scheme": scheme,
        "description": description,
        "organizationName": organizationName,
        "orgLogoUrl": orgLogoUrl,
        "issuerName": issuerName,
      };
}

class FreezeCardRes {
  FreezeCardData? data;
  int? statusCode;
  String? message;

  FreezeCardRes({
    this.data,
    this.statusCode,
    this.message,
  });

  factory FreezeCardRes.fromJson(Map<String, dynamic> json) => FreezeCardRes(
        data:
            json["data"] == null ? null : FreezeCardData.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class FreezeCardData {
  String? id;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  String? ownerId;
  String? organizationId;
  String? accountNumber;
  String? ledgerAccountNumber;
  bool? pndEnabled;
  String? status;
  int? accountLimit;
  String? accountName;
  String? currency;
  dynamic tag;
  dynamic appId;
  dynamic dataDeletedAt;

  FreezeCardData({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.ownerId,
    this.organizationId,
    this.accountNumber,
    this.ledgerAccountNumber,
    this.pndEnabled,
    this.status,
    this.accountLimit,
    this.accountName,
    this.currency,
    this.tag,
    this.appId,
    this.dataDeletedAt,
  });

  factory FreezeCardData.fromJson(Map<String, dynamic> json) => FreezeCardData(
        id: json["id"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        deletedAt: json["deletedAt"],
        ownerId: json["ownerId"],
        organizationId: json["organizationId"],
        accountNumber: json["accountNumber"],
        ledgerAccountNumber: json["ledgerAccountNumber"],
        pndEnabled: json["pndEnabled"],
        status: json["status"],
        accountLimit: json["accountLimit"],
        accountName: json["accountName"],
        currency: json["currency"],
        tag: json["tag"],
        appId: json["appId"],
        dataDeletedAt: json["deleted_at"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "deletedAt": deletedAt,
        "ownerId": ownerId,
        "organizationId": organizationId,
        "accountNumber": accountNumber,
        "ledgerAccountNumber": ledgerAccountNumber,
        "pndEnabled": pndEnabled,
        "status": status,
        "accountLimit": accountLimit,
        "accountName": accountName,
        "currency": currency,
        "tag": tag,
        "appId": appId,
        "deleted_at": dataDeletedAt,
      };
}

class OtpPinSetRes {
  OtpPinSetResData? data;
  int? statusCode;
  String? message;

  OtpPinSetRes({
    this.data,
    this.statusCode,
    this.message,
  });

  factory OtpPinSetRes.fromJson(Map<String, dynamic> json) => OtpPinSetRes(
        data: json["data"] == null
            ? null
            : OtpPinSetResData.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class OtpPinSetResData {
  String? cardId;
  String? otp;
  String? id;

  OtpPinSetResData({
    this.cardId,
    this.otp,
    this.id,
  });

  factory OtpPinSetResData.fromJson(Map<String, dynamic> json) =>
      OtpPinSetResData(
        cardId: json["cardId"],
        otp: json["otp"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "cardId": cardId,
        "otp": otp,
        "id": id,
      };
}



