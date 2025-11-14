// To parse this JSON data, do
//
//     final CustomerCardResponse = CustomerCardResponseFromJson(jsonString);

import 'dart:convert';

import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/mixins/searchable.dart';
import 'package:intl/intl.dart';

class CustomerCardResponse {
  List<CustomerData>? data;
  int? statusCode;
  String? message;

  CustomerCardResponse({
    this.data,
    this.statusCode,
    this.message,
  });

  factory CustomerCardResponse.fromJson(Map<String, dynamic> json) =>
      CustomerCardResponse(
        data: json["data"] == null
            ? []
            : List<CustomerData>.from(
                json["data"]!.map((x) => CustomerData.fromJson(x))),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "statusCode": statusCode,
        "message": message,
      };
}

class CustomerData implements Searchable {
  String? organizationId;
  String? organizationName;
  String? ownerId;
  String? ownerName;
  double? walletBalance;
  String? walletId;
  String? cardId;
  String? cardPan;
  String? cardScheme;
  String? status;
  String? accountName;
  String? accountNumber;
  DateTime? dateAssigned;

  CustomerData({
    this.organizationId,
    this.organizationName,
    this.ownerId,
    this.ownerName,
    this.walletBalance,
    this.walletId,
    this.cardId,
    this.cardPan,
    this.accountName,
    this.accountNumber,
    this.cardScheme,
    this.status,
    this.dateAssigned,
  });

  factory CustomerData.fromJson(Map<String, dynamic> json) => CustomerData(
        organizationId: json["organizationId"] ?? "",
        organizationName: json["organizationName"] ?? "",
        ownerId: json["ownerId"] ?? "",
        ownerName: json["ownerName"] ?? "",
        walletBalance: json["walletBalance"] != null
            ? (json["walletBalance"] as num?)?.toDouble()
            : null,
        walletId: json["walletId"] ?? "",
        cardId: json["cardId"] ?? "",
        cardPan: json["cardPan"] ?? "",
        cardScheme: json["cardScheme"] ?? "",
        status: json["status"] ?? "",
        accountName: json["accountName"] ?? "",
        accountNumber: json["accountNumber"] ?? "",
        dateAssigned: json["dateAssigned"] == null
            ? null
            : DateTime.parse(json["dateAssigned"]),
      );

  Map<String, dynamic> toJson() => {
        "organizationId": organizationId,
        "organizationName": organizationName,
        "ownerId": ownerId,
        "ownerName": ownerName,
        "walletBalance": walletBalance,
        "walletId": walletId,
        "cardId": cardId,
        "cardPan": cardPan,
        "cardScheme": cardScheme,
        "accountName": accountName,
        "accountNumber": accountNumber,
        "status": status,
        "dateAssigned": dateAssigned?.toIso8601String(),
      };

  String get formattedDate {
    if (dateAssigned != null) {
      return DateFormat('dd/MM/yy').format(dateAssigned!);
    } else {
      return "N/A";
    }
  }

  @override
  String getSubtitle() {
    return cardPan!.value.toLowerCase();
  }

  @override
  String getTitle() {
    return organizationName.value.toUpperCase();
  }

  @override
  bool search(String filter) {
    var acronym = "";
    var acronymTwoChars = "";
    final title = getTitle();
    final subtitle = getSubtitle();
    if (title.trim().isEmpty) return false;
    if (subtitle.trim().isEmpty) return false;

    acronym = title
        .split(" ")
        .where((i) => i.isNotEmpty)
        .map((i) => i.substring(0, 1))
        .join("");
    acronymTwoChars = title
        .split(" ")
        .where((i) => i.isNotEmpty)
        .map((i) => i.substring(0, title.length > 1 ? 2 : 1))
        .join("");

    return title.contains(RegExp(filter, caseSensitive: false)) ||
        acronym.contains(RegExp(filter, caseSensitive: false)) ||
        acronymTwoChars.contains(RegExp(filter, caseSensitive: false));
  }
}

class SessionIdRes {
  String? sessionId;

  SessionIdRes({
    this.sessionId,
  });

  factory SessionIdRes.fromJson(Map<String, dynamic> json) => SessionIdRes(
        sessionId: json["sessionId"],
      );

  Map<String, dynamic> toJson() => {
        "sessionId": sessionId,
      };
}
