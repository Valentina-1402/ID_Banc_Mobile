// import 'dart:convert';

// import 'package:equatable/equatable.dart';


// class User extends Equatable {
//   final int? id;
//   final DateTime? createdAt;
//   final int? payedAccountProfileId;
//   final dynamic payedAccountProfile;
//   final String? name;
//   final dynamic phoneNumberVerifiedAt;
//   final String? lastName;
//   final String? firstName;
//   final String? email;
//   final String? country;
//   final String? phoneNumber;
//   final String? phoneNumberCountryCode;
//   final String? profilePictureUrl;
//   final String? role;
//   final dynamic wallet;
//   final dynamic reservedBankAccount;
//   final bool? emailVerified;
//   final bool? isAccountActive;
//   final String? cognitoId;
//   final String? token;
//   final bool? hasTransactionPin;
//   final dynamic payedAccountProfiles;
//   final dynamic payedAccountProfilePermission;
//   final String? gender;
//   final dynamic dateOfBirth;
//   final KycProfile? kycProfile;
//   final String? address;
//   final String? state;
//   final String? localGovernment;
//   final String? coordinates;
//   final String? userTier;

//   const User({
//     this.id,
//     this.createdAt,
//     this.payedAccountProfileId,
//     this.payedAccountProfile,
//     this.name,
//     this.phoneNumberVerifiedAt,
//     this.lastName,
//     this.firstName,
//     this.email,
//     this.country,
//     this.phoneNumber,
//     this.phoneNumberCountryCode,
//     this.profilePictureUrl,
//     this.role,
//     this.wallet,
//     this.reservedBankAccount,
//     this.emailVerified,
//     this.isAccountActive,
//     this.cognitoId,
//     this.token,
//     this.hasTransactionPin,
//     this.payedAccountProfiles,
//     this.payedAccountProfilePermission,
//     this.gender,
//     this.dateOfBirth,
//     this.kycProfile,
//     this.address,
//     this.state,
//     this.localGovernment,
//     this.coordinates,
//     this.userTier,
//   });

//   factory User.fromMap(Map<String, dynamic> data) => User(
//         id: data['id'] as int?,
//         createdAt: data['created_at'] == null
//             ? null
//             : DateTime.parse(data['created_at'] as String),
//         payedAccountProfileId: data['payed_account_profile_id'] as int?,
//         payedAccountProfile: data['payed_account_profile'] as dynamic,
//         name: data['name'] as String?,
//         phoneNumberVerifiedAt: data['phone_number_verified_at'] as dynamic,
//         lastName: data['last_name'] as String?,
//         firstName: data['first_name'] as String?,
//         email: data['email'] as String?,
//         country: data['country'] as String?,
//         phoneNumber: data['phone_number'] as String?,
//         phoneNumberCountryCode: data['PhoneNumberCountryCode'] as String?,
//         profilePictureUrl: data['profile_picture_url'] as String?,
//         role: data['role'] as String?,
//         wallet: data['wallet'] as dynamic,
//         reservedBankAccount: data['reserved_bank_account'] as dynamic,
//         emailVerified: data['email_verified'] as bool?,
//         isAccountActive: data['is_account_active'] as bool?,
//         cognitoId: data['cognito_id'] as String?,
//         token: data['token'] as String?,
//         hasTransactionPin: data['has_transaction_pin'] as bool?,
//         payedAccountProfiles: data['payed_account_profiles'] as dynamic,
//         payedAccountProfilePermission:
//             data['payed_account_profile_permission'] as dynamic,
//         gender: data['gender'] as String?,
//         dateOfBirth: data['date_of_birth'] as dynamic,
//         kycProfile: data['kyc_profile'] == null
//             ? null
//             : KycProfile.fromMap(data['kyc_profile'] as Map<String, dynamic>),
//         address: data['address'] as String?,
//         state: data['state'] as String?,
//         localGovernment: data['local_government'] as String?,
//         coordinates: data['coordinates'] as String?,
//         userTier: data['user_tier'] as String?,
//       );

//   Map<String, dynamic> toMap() => {
//         'id': id,
//         'created_at': createdAt?.toIso8601String(),
//         'payed_account_profile_id': payedAccountProfileId,
//         'payed_account_profile': payedAccountProfile,
//         'name': name,
//         'phone_number_verified_at': phoneNumberVerifiedAt,
//         'last_name': lastName,
//         'first_name': firstName,
//         'email': email,
//         'country': country,
//         'phone_number': phoneNumber,
//         'PhoneNumberCountryCode': phoneNumberCountryCode,
//         'profile_picture_url': profilePictureUrl,
//         'role': role,
//         'wallet': wallet,
//         'reserved_bank_account': reservedBankAccount,
//         'email_verified': emailVerified,
//         'is_account_active': isAccountActive,
//         'cognito_id': cognitoId,
//         'token': token,
//         'has_transaction_pin': hasTransactionPin,
//         'payed_account_profiles': payedAccountProfiles,
//         'payed_account_profile_permission': payedAccountProfilePermission,
//         'gender': gender,
//         'date_of_birth': dateOfBirth,
//         'kyc_profile': kycProfile?.toMap(),
//         'address': address,
//         'state': state,
//         'local_government': localGovernment,
//         'coordinates': coordinates,
//         'user_tier': userTier,
//       };

//   /// `dart:convert`
//   ///
//   /// Parses the string and returns the resulting Json object as [User].
//   factory User.fromJson(String data) {
//     return User.fromMap(json.decode(data) as Map<String, dynamic>);
//   }

//   /// `dart:convert`
//   ///
//   /// Converts [User] to a JSON string.
//   String toJson() => json.encode(toMap());

//   User copyWith({
//     int? id,
//     DateTime? createdAt,
//     int? payedAccountProfileId,
//     dynamic payedAccountProfile,
//     String? name,
//     dynamic phoneNumberVerifiedAt,
//     String? lastName,
//     String? firstName,
//     String? email,
//     String? country,
//     String? phoneNumber,
//     String? phoneNumberCountryCode,
//     String? profilePictureUrl,
//     String? role,
//     dynamic wallet,
//     dynamic reservedBankAccount,
//     bool? emailVerified,
//     bool? isAccountActive,
//     String? cognitoId,
//     String? token,
//     bool? hasTransactionPin,
//     dynamic payedAccountProfiles,
//     dynamic payedAccountProfilePermission,
//     String? gender,
//     dynamic dateOfBirth,
//     KycProfile? kycProfile,
//     String? address,
//     String? state,
//     String? localGovernment,
//     String? coordinates,
//     String? userTier,
//   }) {
//     return User(
//       id: id ?? this.id,
//       createdAt: createdAt ?? this.createdAt,
//       payedAccountProfileId:
//           payedAccountProfileId ?? this.payedAccountProfileId,
//       payedAccountProfile: payedAccountProfile ?? this.payedAccountProfile,
//       name: name ?? this.name,
//       phoneNumberVerifiedAt:
//           phoneNumberVerifiedAt ?? this.phoneNumberVerifiedAt,
//       lastName: lastName ?? this.lastName,
//       firstName: firstName ?? this.firstName,
//       email: email ?? this.email,
//       country: country ?? this.country,
//       phoneNumber: phoneNumber ?? this.phoneNumber,
//       phoneNumberCountryCode:
//           phoneNumberCountryCode ?? this.phoneNumberCountryCode,
//       profilePictureUrl: profilePictureUrl ?? this.profilePictureUrl,
//       role: role ?? this.role,
//       wallet: wallet ?? this.wallet,
//       reservedBankAccount: reservedBankAccount ?? this.reservedBankAccount,
//       emailVerified: emailVerified ?? this.emailVerified,
//       isAccountActive: isAccountActive ?? this.isAccountActive,
//       cognitoId: cognitoId ?? this.cognitoId,
//       token: token ?? this.token,
//       hasTransactionPin: hasTransactionPin ?? this.hasTransactionPin,
//       payedAccountProfiles: payedAccountProfiles ?? this.payedAccountProfiles,
//       payedAccountProfilePermission:
//           payedAccountProfilePermission ?? this.payedAccountProfilePermission,
//       gender: gender ?? this.gender,
//       dateOfBirth: dateOfBirth ?? this.dateOfBirth,
//       kycProfile: kycProfile ?? this.kycProfile,
//       address: address ?? this.address,
//       state: state ?? this.state,
//       localGovernment: localGovernment ?? this.localGovernment,
//       coordinates: coordinates ?? this.coordinates,
//       userTier: userTier ?? this.userTier,
//     );
//   }

//   @override
//   bool get stringify => true;

//   @override
//   List<Object?> get props {
//     return [
//       id,
//       createdAt,
//       payedAccountProfileId,
//       payedAccountProfile,
//       name,
//       phoneNumberVerifiedAt,
//       lastName,
//       firstName,
//       email,
//       country,
//       phoneNumber,
//       phoneNumberCountryCode,
//       profilePictureUrl,
//       role,
//       wallet,
//       reservedBankAccount,
//       emailVerified,
//       isAccountActive,
//       cognitoId,
//       token,
//       hasTransactionPin,
//       payedAccountProfiles,
//       payedAccountProfilePermission,
//       gender,
//       dateOfBirth,
//       kycProfile,
//       address,
//       state,
//       localGovernment,
//       coordinates,
//       userTier,
//     ];
//   }
// }
