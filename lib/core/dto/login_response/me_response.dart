// To parse this JSON data, do
//
//     final MeResponse = MeResponseFromJson(jsonString);

import 'dart:convert';

MeResponse MeResponseFromJson(String str) =>
    MeResponse.fromJson(json.decode(str));

String MeResponseToJson(MeResponse data) => json.encode(data.toJson());

class MeResponse {
  String? status;
  int? statusCode;
  DateTime? timestamp;
  Data? data;

  MeResponse({
    this.status,
    this.statusCode,
    this.timestamp,
    this.data,
  });

  factory MeResponse.fromJson(Map<String, dynamic> json) => MeResponse(
        status: json["status"],
        statusCode: json["statusCode"],
        timestamp: json["timestamp"] == null
            ? null
            : DateTime.parse(json["timestamp"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "statusCode": statusCode,
        "timestamp": timestamp?.toIso8601String(),
        "data": data?.toJson(),
      };

  factory MeResponse.fromMap(String data) {
    return MeResponse.fromJson(json.decode(data) as Map<String, dynamic>);
  }

  String toMap() => json.encode(toJson());
}

class Data {
  User? user;
  List<Organization>? organizations;

  Data({
    this.user,
    this.organizations,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        organizations: json["organizations"] == null
            ? []
            : List<Organization>.from(
                json["organizations"]!.map((x) => Organization.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
        "organizations": organizations == null
            ? []
            : List<dynamic>.from(organizations!.map((x) => x.toJson())),
      };
}

class Organization {
  String? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  dynamic deletedAt;
  String? userId;
  String? name;
  String? description;
  String? appId;
  String? conversationExpiry;
  dynamic organizationDeletedAt;
  List<Map<String, String?>>? agents;

  Organization({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.userId,
    this.name,
    this.description,
    this.appId,
    this.conversationExpiry,
    this.organizationDeletedAt,
    this.agents,
  });

  factory Organization.fromJson(Map<String, dynamic> json) => Organization(
        id: json["id"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        deletedAt: json["deletedAt"],
        userId: json["userId"],
        name: json["name"],
        description: json["description"],
        appId: json["appId"],
        conversationExpiry: json["conversationExpiry"],
        organizationDeletedAt: json["deleted_at"],
        agents: json["agents"] == null
            ? []
            : List<Map<String, String?>>.from(json["agents"]!.map((x) =>
                Map.from(x).map((k, v) => MapEntry<String, String?>(k, v)))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "deletedAt": deletedAt,
        "userId": userId,
        "name": name,
        "description": description,
        "appId": appId,
        "conversationExpiry": conversationExpiry,
        "deleted_at": organizationDeletedAt,
        "agents": agents == null
            ? []
            : List<dynamic>.from(agents!.map((x) =>
                Map.from(x).map((k, v) => MapEntry<String, dynamic>(k, v)))),
      };
}

class User {
  String? id;
  String? email;
  String? firstName;
  String? lastName;
  dynamic phoneNumber;
  bool? isActive;
  DateTime? lastLogin;
  DateTime? createdAt;
  DateTime? updatedAt;

  User({
    this.id,
    this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.isActive,
    this.lastLogin,
    this.createdAt,
    this.updatedAt,
  });



  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        email: json["email"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phoneNumber: json["phoneNumber"],
        isActive: json["isActive"],
        lastLogin: json["lastLogin"] == null
            ? null
            : DateTime.parse(json["lastLogin"]),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "phoneNumber": phoneNumber,
        "isActive": isActive,
        "lastLogin": lastLogin?.toIso8601String(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
