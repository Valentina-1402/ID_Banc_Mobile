import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/mixins/searchable.dart';
import 'package:intl/intl.dart';

class CardTransactionHistoryRes {
  Data? data;
  int? statusCode;
  String? message;

  CardTransactionHistoryRes({
    this.data,
    this.statusCode,
    this.message,
  });

  factory CardTransactionHistoryRes.fromJson(Map<String, dynamic> json) =>
      CardTransactionHistoryRes(
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "statusCode": statusCode,
        "message": message,
      };
}

class Data {
  List<TransHistoryData>? data;
  int? page;
  int? total;
  int? totalRecords;

  Data({
    this.data,
    this.page,
    this.total,
    this.totalRecords,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        data: json["data"] == null
            ? []
            : List<TransHistoryData>.from(
                json["data"]!.map((x) => TransHistoryData.fromJson(x))),
        page: json["page"],
        total: json["total"],
        totalRecords: json["totalRecords"],
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "page": page,
        "total": total,
        "totalRecords": totalRecords,
      };
}

class TransHistoryData implements Searchable {
  String? id;
  double? amount;
  String? type;
  String? memo;
  String? createdAt;
  String? paymentMethod;
  String? status;
  Account? toAccount;
  Account? fromAccount;
  String? customerName;
  String? clientRef;
  dynamic chargeTxId;
  String? organizationId;
  String? shortTxRef;
  dynamic reversedTxId;
  dynamic callbackMetaData;
  dynamic txMetaData;
  dynamic sessionId;
  dynamic attachmentUrl;

  TransHistoryData({
    this.id,
    this.amount,
    this.type,
    this.memo,
    this.createdAt,
    this.paymentMethod,
    this.status,
    this.toAccount,
    this.fromAccount,
    this.customerName,
    this.clientRef,
    this.chargeTxId,
    this.organizationId,
    this.shortTxRef,
    this.reversedTxId,
    this.callbackMetaData,
    this.txMetaData,
    this.sessionId,
    this.attachmentUrl,
  });

  factory TransHistoryData.fromJson(Map<String, dynamic> json) =>
      TransHistoryData(
        id: json["id"] ?? "",
        amount: json["amount"] != null
            ? (json["amount"] as num?)?.toDouble()
            : null,
        type: json["type"] ?? "",
        memo: json["memo"] ?? "",
        createdAt: json["createdAt"] ?? "",
        paymentMethod: json["paymentMethod"] ?? "",
        status: json["status"] ?? "",
        toAccount: json["toAccount"] == null
            ? null
            : Account.fromJson(json["toAccount"]),
        fromAccount: json["fromAccount"] == null
            ? null
            : Account.fromJson(json["fromAccount"]),
        customerName: json["customerName"] ?? "",
        clientRef: json["clientRef"] ?? "",
        chargeTxId: json["chargeTxId"] ?? "",
        organizationId: json["organizationId"] ?? "",
        shortTxRef: json["shortTxRef"] ?? "",
        reversedTxId: json["reversedTxId"] ?? "",
        callbackMetaData: json["callbackMetaData"] ?? "",
        txMetaData: json["txMetaData"] ?? "",
        sessionId: json["sessionId"] ?? "",
        attachmentUrl: json["attachmentUrl"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "amount": amount,
        "type": type,
        "memo": memo,
        "createdAt": createdAt,
        "paymentMethod": paymentMethod,
        "status": status,
        "toAccount": toAccount?.toJson(),
        "fromAccount": fromAccount?.toJson(),
        "customerName": customerName,
        "clientRef": clientRef,
        "chargeTxId": chargeTxId,
        "organizationId": organizationId,
        "shortTxRef": shortTxRef,
        "reversedTxId": reversedTxId,
        "callbackMetaData": callbackMetaData,
        "txMetaData": txMetaData,
        "sessionId": sessionId,
        "attachmentUrl": attachmentUrl,
      };

  String getFormattedCreatedAt() {
    if (createdAt == null || createdAt!.isEmpty) return '';
    String dateTimePart = createdAt!.split(' ').sublist(0, 5).join(' ');
    final DateFormat formatter = DateFormat("EEE MMM dd yyyy HH:mm:ss");
    try {
      final DateTime parsedDate = formatter.parse(dateTimePart);

      String formattedDate = formatter.format(parsedDate);
      return formattedDate;
    } catch (e) {
      print("Error parsing date: $e");
      return '';
    }
  }

  String getFormattedCreatedAt2() {
    if (createdAt == null || createdAt!.isEmpty) return '';

    String dateTimePart = createdAt!.split(' ').sublist(0, 5).join(' ');
    final DateFormat parser = DateFormat("EEE MMM dd yyyy HH:mm:ss");
    try {
      final DateTime parsedDate = parser.parse(dateTimePart);
      final DateFormat formatter = DateFormat("MMM dd, hh:mma");
      String formattedDate = formatter.format(parsedDate);
      return formattedDate;
    } catch (e) {
      print("Error parsing date: $e");
      return '';
    }
  }

  String getOrdinalSuffix(int day) {
    if (day >= 11 && day <= 13) {
      return 'th';
    }
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  String getFormattedCreatedAt3() {
    if (createdAt == null || createdAt!.isEmpty) return '';

    String dateTimePart = createdAt!.split(' ').sublist(0, 5).join(' ');
    final DateFormat parser = DateFormat("EEE MMM dd yyyy HH:mm:ss");
    try {
      final DateTime parsedDate = parser.parse(dateTimePart);

      int day = parsedDate.day;
      String suffix = getOrdinalSuffix(day);

      final DateFormat dayFormatter = DateFormat("dd");
      final DateFormat monthYearFormatter = DateFormat("MMM yyyy, hh:mm a");
      String formattedDay = dayFormatter.format(parsedDate);
      String formattedMonthYear = monthYearFormatter.format(parsedDate);

      String formattedDate = '$formattedDay$suffix $formattedMonthYear';
      return formattedDate;
    } catch (e) {
      print("Error parsing date: $e");
      return '';
    }
  }

  double getPositiveAmount() {
    return amount != null ? amount!.abs() : 0.0;
  }

  @override
  String getSubtitle() {
    return memo!.value.toLowerCase();
  }

  @override
  String getTitle() {
    return customerName.value.toUpperCase();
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

class Account {
  String? id;
  String? accountNumber;
  String? name;

  Account({
    this.id,
    this.accountNumber,
    this.name,
  });

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        id: json["id"],
        accountNumber: json["accountNumber"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "accountNumber": accountNumber,
        "name": name,
      };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
