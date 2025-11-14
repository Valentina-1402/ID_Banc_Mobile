import 'dart:convert';

import 'package:equatable/equatable.dart';

class BvnDetails extends Equatable {
  final String? bvn;
  final String? phoneNumber;
  final String? dateOfBirth;

  const BvnDetails({this.bvn, this.phoneNumber, this.dateOfBirth});

  factory BvnDetails.fromMap(Map<String, dynamic> data) => BvnDetails(
        bvn: data['bvn'] as String?,
        phoneNumber: data['phone_number'] as String?,
        dateOfBirth: data['date_of_birth'] as String?,
      );

  Map<String, dynamic> toMap() => {
        'bvn': bvn,
        'phone_number': phoneNumber,
        'date_of_birth': dateOfBirth,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [BvnDetails].
  factory BvnDetails.fromJson(String data) {
    return BvnDetails.fromMap(json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [BvnDetails] to a JSON string.
  String toJson() => json.encode(toMap());

  BvnDetails copyWith({
    String? bvn,
    String? phoneNumber,
    String? dateOfBirth,
  }) {
    return BvnDetails(
      bvn: bvn ?? this.bvn,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [bvn, phoneNumber, dateOfBirth];
}
