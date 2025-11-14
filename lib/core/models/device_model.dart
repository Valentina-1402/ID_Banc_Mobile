import 'dart:convert';

class DeviceModel {
  int? id;
  int? userId;
  String? deviceId;
  String? devicePushNotificationToken;
  String? deviceVersion;
  String? deviceName;

  DeviceModel({
    this.id,
    this.userId,
    this.deviceId,
    this.devicePushNotificationToken,
    this.deviceVersion,
    this.deviceName,
  });

  factory DeviceModel.fromRawJson(String str) =>
      DeviceModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DeviceModel.fromJson(Map<String, dynamic> json) => DeviceModel(
        id: json["id"],
        userId: json["user_id"],
        deviceId: json["device_id"],
        devicePushNotificationToken: json["device_push_notification_token"],
        deviceVersion: json["device_version"],
        deviceName: json["device_name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "device_id": deviceId,
        "device_push_notification_token": devicePushNotificationToken,
        "device_version": deviceVersion,
        "device_name": deviceName,
      };
}
