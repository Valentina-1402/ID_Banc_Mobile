import 'dart:convert';

class LivenessResponse {
    String? status;
    int? statusCode;
    DateTime? timestamp;
    Data? data;

    LivenessResponse({
        this.status,
        this.statusCode,
        this.timestamp,
        this.data,
    });

    factory LivenessResponse.fromRawJson(String str) => LivenessResponse.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory LivenessResponse.fromJson(Map<String, dynamic> json) => LivenessResponse(
        status: json["status"],
        statusCode: json["statusCode"],
        timestamp: json["timestamp"] == null ? null : DateTime.parse(json["timestamp"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "statusCode": statusCode,
        "timestamp": timestamp?.toIso8601String(),
        "data": data?.toJson(),
    };
}

class Data {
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

    Data({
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

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
    String? responseCode;
    String? description;
    String? verificationType;
    String? verificationStatus;
    String? transactionStatus;
    String? transactionReference;
    String? transactionDate;
    dynamic searchParameter;
    dynamic callBackUrl;
    int? livenessScore;
    dynamic paymentRef;
    List<Response>? response;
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
        response: json["response"] == null ? [] : List<Response>.from(json["response"]!.map((x) => Response.fromJson(x))),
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
        "response": response == null ? [] : List<dynamic>.from(response!.map((x) => x.toJson())),
        "faceMatch": faceMatch,
        "licenseSessionId": licenseSessionId,
        "remainingLicenseSessionRound": remainingLicenseSessionRound,
    };
}

class Response {
    BoundingBox? boundingBox;
    AgeRange? ageRange;
    Beard? smile;
    Beard? eyeglasses;
    Beard? sunglasses;
    Gender? gender;
    Beard? beard;
    Beard? mustache;
    Beard? eyesOpen;
    Beard? mouthOpen;
    List<Emotion>? emotions;
    List<Landmark>? landmarks;
    Quality? quality;
    double? confidence;
    Beard? faceOccluded;

    Response({
        this.boundingBox,
        this.ageRange,
        this.smile,
        this.eyeglasses,
        this.sunglasses,
        this.gender,
        this.beard,
        this.mustache,
        this.eyesOpen,
        this.mouthOpen,
        this.emotions,
        this.landmarks,
        this.quality,
        this.confidence,
        this.faceOccluded,
    });

    factory Response.fromRawJson(String str) => Response.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Response.fromJson(Map<String, dynamic> json) => Response(
        boundingBox: json["boundingBox"] == null ? null : BoundingBox.fromJson(json["boundingBox"]),
        ageRange: json["ageRange"] == null ? null : AgeRange.fromJson(json["ageRange"]),
        smile: json["smile"] == null ? null : Beard.fromJson(json["smile"]),
        eyeglasses: json["eyeglasses"] == null ? null : Beard.fromJson(json["eyeglasses"]),
        sunglasses: json["sunglasses"] == null ? null : Beard.fromJson(json["sunglasses"]),
        gender: json["gender"] == null ? null : Gender.fromJson(json["gender"]),
        beard: json["beard"] == null ? null : Beard.fromJson(json["beard"]),
        mustache: json["mustache"] == null ? null : Beard.fromJson(json["mustache"]),
        eyesOpen: json["eyesOpen"] == null ? null : Beard.fromJson(json["eyesOpen"]),
        mouthOpen: json["mouthOpen"] == null ? null : Beard.fromJson(json["mouthOpen"]),
        emotions: json["emotions"] == null ? [] : List<Emotion>.from(json["emotions"]!.map((x) => Emotion.fromJson(x))),
        landmarks: json["landmarks"] == null ? [] : List<Landmark>.from(json["landmarks"]!.map((x) => Landmark.fromJson(x))),
        quality: json["quality"] == null ? null : Quality.fromJson(json["quality"]),
        confidence: json["confidence"]?.toDouble(),
        faceOccluded: json["faceOccluded"] == null ? null : Beard.fromJson(json["faceOccluded"]),
    );

    Map<String, dynamic> toJson() => {
        "boundingBox": boundingBox?.toJson(),
        "ageRange": ageRange?.toJson(),
        "smile": smile?.toJson(),
        "eyeglasses": eyeglasses?.toJson(),
        "sunglasses": sunglasses?.toJson(),
        "gender": gender?.toJson(),
        "beard": beard?.toJson(),
        "mustache": mustache?.toJson(),
        "eyesOpen": eyesOpen?.toJson(),
        "mouthOpen": mouthOpen?.toJson(),
        "emotions": emotions == null ? [] : List<dynamic>.from(emotions!.map((x) => x.toJson())),
        "landmarks": landmarks == null ? [] : List<dynamic>.from(landmarks!.map((x) => x.toJson())),
        "quality": quality?.toJson(),
        "confidence": confidence,
        "faceOccluded": faceOccluded?.toJson(),
    };
}

class AgeRange {
    int? low;
    int? high;

    AgeRange({
        this.low,
        this.high,
    });

    factory AgeRange.fromRawJson(String str) => AgeRange.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AgeRange.fromJson(Map<String, dynamic> json) => AgeRange(
        low: json["low"],
        high: json["high"],
    );

    Map<String, dynamic> toJson() => {
        "low": low,
        "high": high,
    };
}

class Beard {
    bool? value;
    double? confidence;

    Beard({
        this.value,
        this.confidence,
    });

    factory Beard.fromRawJson(String str) => Beard.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Beard.fromJson(Map<String, dynamic> json) => Beard(
        value: json["value"],
        confidence: json["confidence"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "confidence": confidence,
    };
}

class BoundingBox {
    double? width;
    double? height;
    double? left;
    double? top;

    BoundingBox({
        this.width,
        this.height,
        this.left,
        this.top,
    });

    factory BoundingBox.fromRawJson(String str) => BoundingBox.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory BoundingBox.fromJson(Map<String, dynamic> json) => BoundingBox(
        width: json["width"]?.toDouble(),
        height: json["height"]?.toDouble(),
        left: json["left"]?.toDouble(),
        top: json["top"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "width": width,
        "height": height,
        "left": left,
        "top": top,
    };
}

class Emotion {
    String? type;
    double? confidence;

    Emotion({
        this.type,
        this.confidence,
    });

    factory Emotion.fromRawJson(String str) => Emotion.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Emotion.fromJson(Map<String, dynamic> json) => Emotion(
        type: json["type"],
        confidence: json["confidence"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "confidence": confidence,
    };
}

class Gender {
    String? value;
    double? confidence;

    Gender({
        this.value,
        this.confidence,
    });

    factory Gender.fromRawJson(String str) => Gender.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Gender.fromJson(Map<String, dynamic> json) => Gender(
        value: json["value"],
        confidence: json["confidence"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "confidence": confidence,
    };
}

class Landmark {
    String? type;
    double? x;
    double? y;

    Landmark({
        this.type,
        this.x,
        this.y,
    });

    factory Landmark.fromRawJson(String str) => Landmark.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Landmark.fromJson(Map<String, dynamic> json) => Landmark(
        type: json["type"],
        x: json["x"]?.toDouble(),
        y: json["y"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "x": x,
        "y": y,
    };
}

class Quality {
    double? brightness;
    double? sharpness;

    Quality({
        this.brightness,
        this.sharpness,
    });

    factory Quality.fromRawJson(String str) => Quality.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Quality.fromJson(Map<String, dynamic> json) => Quality(
        brightness: json["brightness"]?.toDouble(),
        sharpness: json["sharpness"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "brightness": brightness,
        "sharpness": sharpness,
    };
}
