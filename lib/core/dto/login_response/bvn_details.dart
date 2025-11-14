import 'dart:convert';

class BvnDetails {
  String? bvn;
  String? phoneNumber;
  String? dateOfBirth;

  BvnDetails({this.bvn, this.phoneNumber, this.dateOfBirth});

  @override
  String toString() {
    return 'BvnDetails(bvn: $bvn, phoneNumber: $phoneNumber, dateOfBirth: $dateOfBirth)';
  }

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
}
