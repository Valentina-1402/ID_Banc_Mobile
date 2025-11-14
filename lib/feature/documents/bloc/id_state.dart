import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/scan_to_pay_res.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';

class IdState {
  CustomerIdRegReq? request;
  CustomerIdResponse? customerRes;
  OrganizationInfoRes? organizationInfoRes;
  FreezeCardRes? freezeCardRes;
  ChargeCardNfcRes? chargeCardNfcRes;
  OtpPinSetRes? otpPinSetRes;
  bool? setUserPin;
  SessionIdRes? sessionIdRes;

  IdState({
    this.request,
    this.customerRes,
    this.organizationInfoRes,
    this.setUserPin,
    this.otpPinSetRes,
    this.chargeCardNfcRes,
    this.sessionIdRes,
    this.freezeCardRes,
  });

  IdState copyWith({
    CustomerIdRegReq? request,
    CustomerIdResponse? customerRes,
    bool? setUserPin,
    OrganizationInfoRes? organizationInfoRes,
    ChargeCardNfcRes? chargeCardNfcRes,
    OtpPinSetRes? otpPinSetRes,
    SessionIdRes? sessionIdRes,
    FreezeCardRes? freezeCardRes,
  }) {
    return IdState(
      request: request ?? this.request,
      customerRes: customerRes ?? this.customerRes,
      organizationInfoRes: organizationInfoRes ?? this.organizationInfoRes,
      setUserPin: setUserPin ?? this.setUserPin,
      otpPinSetRes: otpPinSetRes ?? this.otpPinSetRes,
      chargeCardNfcRes: chargeCardNfcRes ?? this.chargeCardNfcRes,
      sessionIdRes: sessionIdRes ?? this.sessionIdRes,
      freezeCardRes: freezeCardRes ?? this.freezeCardRes,
    );
  }
}

class IdStateIntitial extends IdState {
  IdStateIntitial()
      : super(customerRes: null, request: null, organizationInfoRes: null);
}

class UnAuthenticated extends IdState {}

class RegisteringCustomer extends IdState {
  CustomerIdResponse? res;

  RegisteringCustomer(this.res) : super(customerRes: res);
}

class ChargingCard extends IdState {
  ChargeCardNfcRes? res;

  ChargingCard(this.res) : super(chargeCardNfcRes: res);
}

class VerifyingOrganization extends IdState {
  OrganizationInfoRes? res;

  VerifyingOrganization(this.res) : super(organizationInfoRes: res);
}

class FreezingCustomerCard extends IdState {
  FreezeCardRes? res;

  FreezingCustomerCard(this.res) : super(freezeCardRes: res);
}

class SedingOtpPinCode extends IdState {
  OtpPinSetRes? res;

  SedingOtpPinCode(this.res) : super(otpPinSetRes: res);
}

class SettingUserPin extends IdState {
  bool? res;

  SettingUserPin(this.res) : super(setUserPin: res);
}

class GeneatingSessionId extends IdState {
  SessionIdRes? res;

  GeneatingSessionId(this.res) : super(sessionIdRes: res);
}

class CustomerRegisteredSuccessful extends IdState {
  CustomerIdResponse? res;

  CustomerRegisteredSuccessful({required this.res}) : super(customerRes: res);
}

class CardChargedSuccessfully extends IdState {
  ChargeCardNfcRes? res;

  CardChargedSuccessfully({required this.res}) : super(chargeCardNfcRes: res);
}

class OrganizationVerifiedSuccessful extends IdState {
  OrganizationInfoRes? res;

  OrganizationVerifiedSuccessful({required this.res})
      : super(organizationInfoRes: res);
}

class CardFrozenSuccessfully extends IdState {
  FreezeCardRes? res;

  CardFrozenSuccessfully({required this.res}) : super(freezeCardRes: res);
}

class CodeSentSuccessfully extends IdState {
  OtpPinSetRes? res;

  CodeSentSuccessfully({required this.res}) : super(otpPinSetRes: res);
}

class SessionIdGeneratedSuccessfully extends IdState {
  SessionIdRes? sessionRes;

  SessionIdGeneratedSuccessfully({this.sessionRes});
}

class UserPinSetSuccessfully extends IdState {
  bool? res;

  UserPinSetSuccessfully({required this.res}) : super(setUserPin: res);
}

class CustomerRegistrationError extends IdState {
  CustomerIdResponse? res;
  String errMsg;

  CustomerRegistrationError(this.res, this.errMsg) : super(customerRes: res);
}

class CardChargeError extends IdState {
  ChargeCardNfcRes? res;
  String errMsg;

  CardChargeError(this.res, this.errMsg) : super(chargeCardNfcRes: res);
}

class OrganizationVerificationError extends IdState {
  OrganizationInfoRes? res;
  String errMsg;

  OrganizationVerificationError(this.res, this.errMsg)
      : super(organizationInfoRes: res);
}

class CardFrozenError extends IdState {
  FreezeCardRes? res;
  String errMsg;

  CardFrozenError(this.res, this.errMsg) : super(freezeCardRes: res);
}

class SetUserPinError extends IdState {
  bool? res;
  String errMsg;

  SetUserPinError(this.res, this.errMsg) : super(setUserPin: res);
}

class OtpError extends IdState {
  OtpPinSetRes? res;
  String errMsg;

  OtpError(this.res, this.errMsg) : super(otpPinSetRes: res);
}

class GenerateSessionIdError extends IdState {
  SessionIdRes? res;
  String errMsg;

  GenerateSessionIdError(
    this.res,
    this.errMsg,
  ) : super(sessionIdRes: res);
}
