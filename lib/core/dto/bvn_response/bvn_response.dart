import 'dart:convert';

class BvnResponses {
    String? status;
    int? statusCode;
    DateTime? timestamp;
    BvnData? data;

    BvnResponses({
        this.status,
        this.statusCode,
        this.timestamp,
        this.data,
    });

    factory BvnResponses.fromRawJson(String str) => BvnResponses.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory BvnResponses.fromJson(Map<String, dynamic> json) => BvnResponses(
        status: json["status"],
        statusCode: json["statusCode"],
        timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
        data: json["data"] == null ? null : BvnData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "statusCode": statusCode,
        "timestamp": timestamp?.toIso8601String(),
        "data": data?.toJson(),
    };
}

class BvnData {
    String? id;
    String? createdAt;
    String? updatedAt;
    dynamic deletedAt;
    String? customerReference;
    String? documentType;
    String? documentNumber;
    String? status;
    ExternalServiceResponse? externalServiceResponse;
    dynamic dataDeletedAt;

    BvnData({
        this.id,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.customerReference,
        this.documentType,
        this.documentNumber,
        this.status,
        this.externalServiceResponse,
        this.dataDeletedAt,
    });

    factory BvnData.fromRawJson(String str) => BvnData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory BvnData.fromJson(Map<String, dynamic> json) => BvnData(
        id: json["id"],
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        deletedAt: json["deletedAt"],
        customerReference: json["customerReference"],
        documentType: json["documentType"],
        documentNumber: json["documentNumber"],
        status: json["status"],
        externalServiceResponse: json["externalServiceResponse"] == null ? null : ExternalServiceResponse.fromJson(json["externalServiceResponse"]),
        dataDeletedAt: json["deleted_at"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "deletedAt": deletedAt,
        "customerReference": customerReference,
        "documentType": documentType,
        "documentNumber": documentNumber,
        "status": status,
        "externalServiceResponse": externalServiceResponse?.toJson(),
        "deleted_at": dataDeletedAt,
    };
}

class ExternalServiceResponse {
    String? status;
    String? message;
    ExternalServiceResponseData? data;

    ExternalServiceResponse({
        this.status,
        this.message,
        this.data,
    });

    factory ExternalServiceResponse.fromRawJson(String str) => ExternalServiceResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ExternalServiceResponse.fromJson(Map<String, dynamic> json) => ExternalServiceResponse(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : ExternalServiceResponseData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
    };
}

class ExternalServiceResponseData {
    String? firstName;
    String? middleName;
    String? lastName;
    DateTime? dob;
    String? phoneNumber1;
    dynamic phoneNumber2;
    DateTime? registrationDate;
    String? email;
    String? gender;
    String? lgaOforigin;
    String? lgaOfResidence;
    String? maritalStatus;
    String? nin;
    String? stateOfOrigin;
    String? stateOfResidence;
    bool? watchListed;
    String? photoId;

    ExternalServiceResponseData({
        this.firstName,
        this.middleName,
        this.lastName,
        this.dob,
        this.phoneNumber1,
        this.phoneNumber2,
        this.registrationDate,
        this.email,
        this.gender,
        this.lgaOforigin,
        this.lgaOfResidence,
        this.maritalStatus,
        this.nin,
        this.stateOfOrigin,
        this.stateOfResidence,
        this.watchListed,
        this.photoId,
    });

    factory ExternalServiceResponseData.fromRawJson(String str) => ExternalServiceResponseData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ExternalServiceResponseData.fromJson(Map<String, dynamic> json) => ExternalServiceResponseData(
        firstName: json["firstName"],
        middleName: json["middleName"],
        lastName: json["lastName"],
        dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
        phoneNumber1: json["phoneNumber1"],
        phoneNumber2: json["phoneNumber2"],
        registrationDate: json["registrationDate"] == null ? null : DateTime.parse(json["registrationDate"]),
        email: json["email"],
        gender: json["gender"],
        lgaOforigin: json["lgaOforigin"],
        lgaOfResidence: json["lgaOfResidence"],
        maritalStatus: json["maritalStatus"],
        nin: json["nin"],
        stateOfOrigin: json["stateOfOrigin"],
        stateOfResidence: json["stateOfResidence"],
        watchListed: json["watchListed"],
        photoId: json["photoId"],
    );

    Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "middleName": middleName,
        "lastName": lastName,
        "dob": "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
        "phoneNumber1": phoneNumber1,
        "phoneNumber2": phoneNumber2,
        "registrationDate": "${registrationDate!.year.toString().padLeft(4, '0')}-${registrationDate!.month.toString().padLeft(2, '0')}-${registrationDate!.day.toString().padLeft(2, '0')}",
        "email": email,
        "gender": gender,
        "lgaOforigin": lgaOforigin,
        "lgaOfResidence": lgaOfResidence,
        "maritalStatus": maritalStatus,
        "nin": nin,
        "stateOfOrigin": stateOfOrigin,
        "stateOfResidence": stateOfResidence,
        "watchListed": watchListed,
        "photoId": photoId,
    };
}
