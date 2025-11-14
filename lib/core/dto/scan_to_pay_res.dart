// To parse this JSON data, do
//
//     final ChargeCardNfcRes = ChargeCardNfcResFromJson(jsonString);

import 'dart:convert';

class ChargeCardNfcRes {
  ChargeCardNfcResData? data;
  int? statusCode;
  String? message;

  ChargeCardNfcRes({
    this.data,
    this.statusCode,
    this.message,
  });

  factory ChargeCardNfcRes.fromJson(Map<String, dynamic> json) =>
      ChargeCardNfcRes(
        data: json["data"] == null
            ? null
            : ChargeCardNfcResData.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class ChargeCardNfcResData {
  bool? isTransactionPinSet;
  TransactionInfo? transactionInfo;

  ChargeCardNfcResData({
    this.isTransactionPinSet,
    this.transactionInfo,
  });

  factory ChargeCardNfcResData.fromJson(Map<String, dynamic> json) =>
      ChargeCardNfcResData(
        isTransactionPinSet: json["isTransactionPinSet"],
        transactionInfo: json["transactionInfo"] == null
            ? null
            : TransactionInfo.fromJson(json["transactionInfo"]),
      );

  Map<String, dynamic> toJson() => {
        "isTransactionPinSet": isTransactionPinSet,
        "transactionInfo": transactionInfo?.toJson(),
      };
}

class TransactionInfo {
  String? transactionRef;
  String? qrCode;
  String? cardPan;
  double? amount;
  String? accountNumber;
  String? customerName;
  String? organizationName;
  double? discountAmount;
  String? date;
  String? channel;

  TransactionInfo({
    this.transactionRef,
    this.qrCode,
    this.cardPan,
    this.amount,
    this.accountNumber,
    this.customerName,
    this.organizationName,
    this.discountAmount,
    this.date,
    this.channel,
  });

  factory TransactionInfo.fromJson(Map<String, dynamic> json) =>
      TransactionInfo(
        transactionRef: json["transactionRef"] ?? "",
        qrCode: json["qrCode"] ?? "",
        cardPan: json["cardPan"] ?? "",
        amount: json["amount"] != null
            ? (json["amount"] as num?)?.toDouble()
            : null,
        accountNumber: json["accountNumber"] ?? "",
        customerName: json["customerName"] ?? "",
        organizationName: json["organizationName"] ?? "",
        discountAmount: json["discountAmount"] != null
            ? (json["discountAmount"] as num?)?.toDouble()
            : null,
        date: json["date"] ?? "",
        channel: json["channel"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "transactionRef": transactionRef,
        "qrCode": qrCode,
        "cardPan": cardPan,
        "amount": amount,
        "accountNumber": accountNumber,
        "customerName": customerName,
        "organizationName": organizationName,
        "discountAmount": discountAmount,
        "date": date,
        "channel": channel,
      };
}
