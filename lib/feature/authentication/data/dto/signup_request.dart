import 'dart:convert';

import 'package:equatable/equatable.dart';

class SignupRequest extends Equatable {
  final String? email;
  final String? password;
  final String? lastName;
  final String? firstName;

  const SignupRequest({
    this.email,
    this.password,
    this.lastName,
    this.firstName,
  });

  factory SignupRequest.fromMap(Map<String, dynamic> data) => SignupRequest(
        email: data['email'] as String?,
        password: data['password'] as String?,
        lastName: data['last_name'] as String?,
        firstName: data['first_name'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'email': email,
        'password': password,
        'last_name': lastName,
        'first_name': firstName,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [SignupRequest].
  factory SignupRequest.fromJson(String data) {
    return SignupRequest.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [SignupRequest] to a JSON string.
  String toJson() => json.encode(toMap());

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [email, password, lastName, firstName];
}
