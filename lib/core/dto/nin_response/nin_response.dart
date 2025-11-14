import 'dart:convert';

class NinResponse {
    String? status;
    int? statusCode;
    DateTime? timestamp;
    NinData? data;

    NinResponse({
        this.status,
        this.statusCode,
        this.timestamp,
        this.data,
    });

    factory NinResponse.fromRawJson(String str) => NinResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory NinResponse.fromJson(Map<String, dynamic> json) => NinResponse(
        status: json["status"],
        statusCode: json["statusCode"],
        timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
        data: json["data"] == null ? null : NinData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "statusCode": statusCode,
        "timestamp": timestamp?.toIso8601String(),
        "data": data?.toJson(),
    };
}

class NinData {
    String? createdAt;
    String? updatedAt;
    String? id;
    String? customerReference;
    String? documentType;
    String? documentNumber;
    String? status;
    ExternalServiceResponse? externalServiceResponse;
    dynamic deletedAt;

    NinData({
        this.createdAt,
        this.updatedAt,
        this.id,
        this.customerReference,
        this.documentType,
        this.documentNumber,
        this.status,
        this.externalServiceResponse,
        this.deletedAt,
    });

    factory NinData.fromRawJson(String str) => NinData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory NinData.fromJson(Map<String, dynamic> json) => NinData(
        createdAt: json["createdAt"],
        updatedAt: json["updatedAt"],
        id: json["id"],
        customerReference: json["customerReference"],
        documentType: json["documentType"],
        documentNumber: json["documentNumber"],
        status: json["status"],
        externalServiceResponse: json["externalServiceResponse"] == null ? null : ExternalServiceResponse.fromJson(json["externalServiceResponse"]),
        deletedAt: json["deletedAt"],
    );

    Map<String, dynamic> toJson() => {
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "id": id,
        "customerReference": customerReference,
        "documentType": documentType,
        "documentNumber": documentNumber,
        "status": status,
        "externalServiceResponse": externalServiceResponse?.toJson(),
        "deletedAt": deletedAt,
    };
}

class ExternalServiceResponse {
    String? responseCode;
    String? description;
    String? verificationType;
    String? verificationStatus;
    String? transactionStatus;
    String? transactionReference;
    String? transactionDate;
    String? searchParameter;
    dynamic callBackUrl;
    int? livenessScore;
    dynamic paymentRef;
    Response? response;
    dynamic faceMatch;
    dynamic licenseSessionId;
    dynamic remainingLicenseSessionRound;

    ExternalServiceResponse({
        this.responseCode,
        this.description,
        this.verificationType,
        this.verificationStatus,
        this.transactionStatus,
        this.transactionReference,
        this.transactionDate,
        this.searchParameter,
        this.callBackUrl,
        this.livenessScore,
        this.paymentRef,
        this.response,
        this.faceMatch,
        this.licenseSessionId,
        this.remainingLicenseSessionRound,
    });

    factory ExternalServiceResponse.fromRawJson(String str) => ExternalServiceResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ExternalServiceResponse.fromJson(Map<String, dynamic> json) => ExternalServiceResponse(
        responseCode: json["responseCode"],
        description: json["description"],
        verificationType: json["verificationType"],
        verificationStatus: json["verificationStatus"],
        transactionStatus: json["transactionStatus"],
        transactionReference: json["transactionReference"],
        transactionDate: json["transactionDate"],
        searchParameter: json["searchParameter"],
        callBackUrl: json["callBackUrl"],
        livenessScore: json["livenessScore"],
        paymentRef: json["paymentRef"],
        response: json["response"] == null ? null : Response.fromJson(json["response"]),
        faceMatch: json["faceMatch"],
        licenseSessionId: json["licenseSessionId"],
        remainingLicenseSessionRound: json["remainingLicenseSessionRound"],
    );

    Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "description": description,
        "verificationType": verificationType,
        "verificationStatus": verificationStatus,
        "transactionStatus": transactionStatus,
        "transactionReference": transactionReference,
        "transactionDate": transactionDate,
        "searchParameter": searchParameter,
        "callBackUrl": callBackUrl,
        "livenessScore": livenessScore,
        "paymentRef": paymentRef,
        "response": response?.toJson(),
        "faceMatch": faceMatch,
        "licenseSessionId": licenseSessionId,
        "remainingLicenseSessionRound": remainingLicenseSessionRound,
    };
}

class Response {
    String? firstName;
    String? surname;
    String? middleName;
    String? dateOfBirth;
    String? userid;
    String? gender;
    String? trustedNumber;
    String? txid;
    DateTime? ts;
    String? agentId;
    String? photo;
    String? vnin;
    String? vNin;

    Response({
        this.firstName,
        this.surname,
        this.middleName,
        this.dateOfBirth,
        this.userid,
        this.gender,
        this.trustedNumber,
        this.txid,
        this.ts,
        this.agentId,
        this.photo,
        this.vnin,
        this.vNin,
    });

    factory Response.fromRawJson(String str) => Response.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Response.fromJson(Map<String, dynamic> json) => Response(
        firstName: json["firstName"],
        surname: json["surname"],
        middleName: json["middleName"],
        dateOfBirth: json["dateOfBirth"],
        userid: json["userid"],
        gender: json["gender"],
        trustedNumber: json["trustedNumber"],
        txid: json["txid"],
        ts: json["ts"] == null ? null : DateTime.parse(json["ts"]),
        agentId: json["agentID"],
        photo: json["photo"],
        vnin: json["vnin"],
        vNin: json["vNIN"],
    );

    Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "surname": surname,
        "middleName": middleName,
        "dateOfBirth": dateOfBirth,
        "userid": userid,
        "gender": gender,
        "trustedNumber": trustedNumber,
        "txid": txid,
        "ts": ts?.toIso8601String(),
        "agentID": agentId,
        "photo": photo,
        "vnin": vnin,
        "vNIN": vNin,
    };
}
