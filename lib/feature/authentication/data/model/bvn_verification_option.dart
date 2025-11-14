class BvnResponse {
    String? status;
    int? statusCode;
    DateTime? timestamp;
    BvnResponseData? data;

    BvnResponse({
        this.status,
        this.statusCode,
        this.timestamp,
        this.data,
    });

    factory BvnResponse.fromJson(Map<String, dynamic> json) => BvnResponse(
        status: json["status"],
        statusCode: json["statusCode"],
        timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
        data: json["data"] == null ? null : BvnResponseData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "statusCode": statusCode,
        "timestamp": timestamp?.toIso8601String(),
        "data": data?.toJson(),
    };
}

class BvnResponseData {
    String? createdAt;
    String? updatedAt;
    String? id;
    String? customerReference;
    String? documentType;
    String? documentNumber;
    String? status;
    ExternalServiceResponse? externalServiceResponse;
    dynamic deletedAt;

    BvnResponseData({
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

    factory BvnResponseData.fromJson(Map<String, dynamic> json) => BvnResponseData(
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
    String? status;
    String? message;
    ExternalServiceResponseData? data;

    ExternalServiceResponse({
        this.status,
        this.message,
        this.data,
    });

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
    String? sessionId;
    String? bvn;
    List<Method>? methods;

    ExternalServiceResponseData({
        this.sessionId,
        this.bvn,
        this.methods,
    });

    factory ExternalServiceResponseData.fromJson(Map<String, dynamic> json) => ExternalServiceResponseData(
        sessionId: json["session_id"],
        bvn: json["bvn"],
        methods: json["methods"] == null ? [] : List<Method>.from(json["methods"]!.map((x) => Method.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "session_id": sessionId,
        "bvn": bvn,
        "methods": methods == null ? [] : List<dynamic>.from(methods!.map((x) => x.toJson())),
    };
}

class Method {
    String? method;
    String? hint;

    Method({
        this.method,
        this.hint,
    });

    factory Method.fromJson(Map<String, dynamic> json) => Method(
        method: json["method"],
        hint: json["hint"],
    );

    Map<String, dynamic> toJson() => {
        "method": method,
        "hint": hint,
    };
}