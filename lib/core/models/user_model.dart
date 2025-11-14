//
// class UserModel extends Equatable {
//   final int? id;
//   final int? expiresIn;
//   DateTime? expiresAt;
//   final DateTime? phoneNumberVerifiedAt;
//   final String? name;
//   final String? lastName;
//   final String? firstName;
//   final String? email;
//   final String? token;
//   final String? idToken;
//   final String? refreshToken;
//   final String? phoneNumber;
//   final String? phoneNumberCountryCode;
//   final String? bankName;
//   final String? bankCode;
//   final String? accountNumber;
//   final dynamic debitCards;
//   final WalletModel? wallet;
//   final bool emailVerified;
//   final bool hasSeenWelcomeScreen;
//   final bool isAccountActive;
//   final bool hasTransactionPin;
//   final KycModel? kycProfile;
//   final String? profilePictureUrl;
//   final String? birthDate;
//   final String? gender;
//   final int? payedAccountProfileId;
//   final List<AccountProfile> payedAccountProfiles;
//   final String? address;
//   final String? state;
//   final String? coordinates;
//   final String? localGovernment;
//   final String? country;
//
//   KycModel _kycStatus = KycModel();
//
//   bool get isRegistrationComplete {
//     return emailVerified &&
//         phoneNumberVerified &&
//         !isBvnNotVerified &&
//         hasTransactionPin;
//   }
//
//   bool get hasAddress =>
//       address?.isNotEmpty == true &&
//       state?.isNotEmpty == true &&
//       localGovernment?.isNotEmpty == true &&
//       country?.isNotEmpty == true;
//
//   bool get phoneNumberVerified => phoneNumberVerifiedAt != null;
//
//   bool get isBvnNotVerified {
//     return kycProfile == null || kycProfile!.hasValidBvn;
//   }
//
//   set kycStatus(KycModel v) {
//     _kycStatus = v;
//   }
//
//   UserModel({
//     this.id,
//     this.name,
//     this.lastName,
//     this.firstName,
//     this.email,
//     this.emailVerified = false,
//     this.isAccountActive = true,
//     this.hasTransactionPin = false,
//     this.token,
//     this.idToken,
//     this.payedAccountProfileId,
//     this.refreshToken,
//     this.expiresIn,
//     this.phoneNumber,
//     this.phoneNumberCountryCode,
//     this.bankName,
//     this.bankCode,
//     this.accountNumber,
//     this.debitCards,
//     this.wallet,
//     this.hasSeenWelcomeScreen = false,
//     this.profilePictureUrl,
//     this.birthDate,
//     this.gender,
//     this.expiresAt,
//     this.kycProfile,
//     this.phoneNumberVerifiedAt,
//     this.payedAccountProfiles = const [],
//     this.address,
//     this.state,
//     this.coordinates,
//     this.localGovernment,
//     this.country,
//   }) {
//     if (expiresIn != null && expiresIn! > 0 && expiresAt == null) {
//       expiresAt = DateTime.now().add(Duration(seconds: expiresIn!));
//       //this.expiresAt = DateTime.now().add(Duration(seconds: 30));
//     }
//   }
//
//   factory UserModel.fromRawJson(String str) =>
//       UserModel.fromJson(json.decode(str));
//
//   String toRawJson() => json.encode(toJson());
//
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json["id"],
//       payedAccountProfileId: json["payed_account_profile_id"],
//       name: json["name"],
//       lastName: json["last_name"],
//       firstName: json["first_name"],
//       email: json["email"],
//       emailVerified: json["email_verified"] ?? false,
//       isAccountActive: json["is_account_active"] ?? true,
//       hasTransactionPin: json["has_transaction_pin"] ?? false,
//       token: json["token"],
//       idToken: json["id_token"],
//       refreshToken: json["refresh_token"],
//       expiresIn: json["expires_in"],
//       phoneNumber: json["phone_number"],
//       phoneNumberCountryCode: json["phone_number_country_code"],
//       bankName: json["bank_name"],
//       bankCode: json["bank_code"],
//       address: json["address"],
//       state: json["state"],
//       coordinates: json["coordinates"],
//       localGovernment: json["local_government"],
//       country: json["country"],
//       accountNumber: json["account_number"],
//       profilePictureUrl: json["profile_picture_url"],
//       payedAccountProfiles: json["payed_account_profiles"] != null
//           ? List<AccountProfile>.from(
//               (json["payed_account_profiles"] as List<dynamic>)
//                   .map((i) => AccountProfile.fromJson(i))
//                   .toList())
//           : [],
//       gender: json["gender"],
//       birthDate: json["date_of_birth"] == null || json["date_of_birth"] == ""
//           ? json["date_of_birth"]
//           : json["date_of_birth"].toString().substring(0, 10),
//       debitCards: json["debit_cards"],
//       wallet:
//           json["wallet"] == null ? null : WalletModel.fromJson(json["wallet"]),
//       hasSeenWelcomeScreen: json["has_seen_welcome_screen"] ?? false,
//       kycProfile: json["kyc_profile"] == null
//           ? null
//           : KycModel.fromJson(json["kyc_profile"]),
//       phoneNumberVerifiedAt: json["phone_number_verified_at"] == null
//           ? null
//           : DateTime.parse(_ignoreSubMicro(json["phone_number_verified_at"]))
//               .toLocal(),
//     );
//   }
//
//   static String _ignoreSubMicro(String s) {
//     if (s.length > 27) return s.substring(0, 26) + s[s.length - 1];
//     return s;
//   }
//
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "payed_account_profile_id": payedAccountProfileId,
//         "expires_in": expiresIn,
//         "name": name,
//         "last_name": lastName,
//         "first_name": firstName,
//         "email": email,
//         "email_verified": emailVerified,
//         "token": token,
//         "profile_picture_url": profilePictureUrl,
//         "id_token": idToken,
//         "refresh_token": refreshToken,
//         "phone_number": phoneNumber,
//         "phone_number_country_code": phoneNumberCountryCode,
//         "bank_name": bankName,
//         "bank_code": bankCode,
//         "country": country,
//         "account_number": accountNumber,
//         "debit_cards": debitCards,
//         "wallet": wallet == null ? null : wallet!.toJson(),
//         "has_seen_welcome_screen": hasSeenWelcomeScreen,
//         "has_transaction_pin": hasTransactionPin,
//         "is_account_active": isAccountActive,
//         "date_of_birth": birthDate,
//         "gender": gender,
//         "address": address,
//         "state": state,
//         "coordinates": coordinates,
//         "local_government": localGovernment,
//         "kyc_profile": kycProfile,
//         "payed_account_profiles":
//             payedAccountProfiles.map((i) => i.toJson()).toList(),
//       };
//
//   @override
//   List<Object?> get props => [
//         id,
//         name,
//         email,
//         profilePictureUrl,
//         isAccountActive,
//         hasTransactionPin,
//         emailVerified,
//         token,
//         idToken,
//         refreshToken,
//         expiresIn,
//         phoneNumber,
//         bankName,
//         bankCode,
//         accountNumber,
//         debitCards,
//         wallet,
//         hasSeenWelcomeScreen,
//         payedAccountProfileId,
//         birthDate,
//         gender,
//         expiresAt,
//         kycProfile,
//         phoneNumberCountryCode,
//         phoneNumberVerifiedAt,
//         payedAccountProfiles,
//         address,
//         state,
//         localGovernment,
//         coordinates,
//         country,
//       ];
// }
//
