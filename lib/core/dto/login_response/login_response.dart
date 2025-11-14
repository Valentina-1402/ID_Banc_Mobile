import 'dart:convert';

import 'user.dart';

class LoginResponse {
  UserAccount? data;
  String? message;
  bool? success;

  LoginResponse({this.data, this.message, this.success});

  @override
  String toString() {
    return 'LoginResponse(data: $data, message: $message, success: $success)';
  }

  factory LoginResponse.fromMap(Map<String, dynamic> data) => LoginResponse(
        data: data['data'] == null
            ? null
            : UserAccount.fromMap(data['data'] as Map<String, dynamic>),
        message: data['message'] as String?,
        success: data['success'] as bool?,
      );

  Map<String, dynamic> toMap() => {
        'data': data?.toMap(),
        'message': message,
        'success': success,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [LoginResponse].
  factory LoginResponse.fromJson(String data) {
    return LoginResponse.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [LoginResponse] to a JSON string.
  String toJson() => json.encode(toMap());

  LoginResponse copyWith({
    UserAccount? data,
    String? message,
    bool? success,
  }) {
    return LoginResponse(
      data: data ?? this.data,
      message: message ?? this.message,
      success: success ?? this.success,
    );
  }
}
