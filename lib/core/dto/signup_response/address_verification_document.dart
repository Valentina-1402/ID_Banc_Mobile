import 'dart:convert';

import 'package:equatable/equatable.dart';

class AddressVerificationDocument extends Equatable {
  final String? image;
  final bool? isDocument;

  const AddressVerificationDocument({this.image, this.isDocument});

  factory AddressVerificationDocument.fromMap(Map<String, dynamic> data) {
    return AddressVerificationDocument(
      image: data['image'] as String?,
      isDocument: data['is_document'] as bool?,
    );
  }

  Map<String, dynamic> toMap() => {
        'image': image,
        'is_document': isDocument,
      };

  /// `dart:convert`
  ///
  /// Parses the string and returns the resulting Json object as [AddressVerificationDocument].
  factory AddressVerificationDocument.fromJson(String data) {
    return AddressVerificationDocument.fromMap(
        json.decode(data) as Map<String, dynamic>);
  }

  /// `dart:convert`
  ///
  /// Converts [AddressVerificationDocument] to a JSON string.
  String toJson() => json.encode(toMap());

  AddressVerificationDocument copyWith({
    String? image,
    bool? isDocument,
  }) {
    return AddressVerificationDocument(
      image: image ?? this.image,
      isDocument: isDocument ?? this.isDocument,
    );
  }

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [image, isDocument];
}
