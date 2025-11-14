// ignore_for_file: prefer_const_declarations

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/scan_to_pay_res.dart';
import 'package:id_banc_mobile/core/logger/init_logger.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/core/models/charge_card_req.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:logger/logger.dart';

abstract class IdEvent with AppLogger {
  handle(IdBloc bloc, Emitter<IdState> emit);
}

class CustomerIdRegisteration extends IdEvent {
  final CustomerIdRegReq customerReq;

  CustomerIdRegisteration(this.customerReq);

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    final customerUser = bloc.state.customerRes;
    final genericErrorMsg =
        "Error uploading registering customer to organization. Please try again";
    try {
      emit(RegisteringCustomer(customerUser));
      CustomerIdResponse customerIdResponse;
      customerIdResponse =
          await bloc.idRepository.customerIdRegister(customerReq);
      emit(CustomerRegisteredSuccessful(res: customerIdResponse));
    } on DioException catch (e) {
      emit(CustomerRegistrationError(customerUser, e.errMessage));
    } catch (e) {
      emit(CustomerRegistrationError(customerUser, genericErrorMsg));
    }
  }
}

class ScanToPayWithQr extends IdEvent {
  final ChargeCardReq chargeCardReq;

  ScanToPayWithQr(this.chargeCardReq);

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    final chargeCard = bloc.state.chargeCardNfcRes;
    final genericErrorMsg = "Error charging customer card. Please try again";
    try {
      emit(ChargingCard(chargeCard));
      ChargeCardNfcRes chargeCardNfcRes;
      chargeCardNfcRes = await bloc.idRepository.scanToPay(chargeCardReq);
      emit(CardChargedSuccessfully(res: chargeCardNfcRes));
    } on DioException catch (e) {
      Logger().i(e);
      emit(CardChargeError(chargeCard, e.errMessage));
    } catch (e) {
      Logger().i(e);
      emit(CardChargeError(chargeCard, genericErrorMsg));
    }
  }
}

class OrganizationCardScheme extends IdEvent {
  final String cardNumber;

  OrganizationCardScheme({required this.cardNumber});

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    final organizationInfo = bloc.state.organizationInfoRes;
    final genericErrorMsg = "Error verifying organization. Please try again";
    try {
      emit(VerifyingOrganization(organizationInfo));
      OrganizationInfoRes organizationInfoRes;
      organizationInfoRes = await bloc.idRepository.orgCardScheme(cardNumber);
      final pref = app<AuthPreferences>();
      pref.cardNumber = cardNumber;
      emit(OrganizationVerifiedSuccessful(res: organizationInfoRes));
    } on DioException catch (e) {
      Logger().i(e);
      emit(OrganizationVerificationError(organizationInfo, e.errMessage));
    } catch (e) {
      Logger().i(e);
      emit(OrganizationVerificationError(organizationInfo, genericErrorMsg));
    }
  }
}

class FreezeCard extends IdEvent {
  final String cardId;
  final bool freeze;

  FreezeCard({required this.cardId, required this.freeze});

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    final freezeCardInfo = bloc.state.freezeCardRes;
    final genericErrorMsg = "Error freezing customer card. Please try again";
    try {
      emit(FreezingCustomerCard(freezeCardInfo));
      FreezeCardRes freezeCardRes;
      freezeCardRes = await bloc.idRepository.freezeCard(cardId, freeze);
      emit(CardFrozenSuccessfully(res: freezeCardRes));
    } on DioException catch (e) {
      emit(CardFrozenError(freezeCardInfo, e.errMessage));
    } catch (e) {
      emit(CardFrozenError(freezeCardInfo, genericErrorMsg));
    }
  }
}

class SendPinOtp extends IdEvent {
  SendPinOtp();

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    final otpCardResInfo = bloc.state.otpPinSetRes;
    final genericErrorMsg =
        "Error sending otp code for pin set up. Please try again";
    final cardId = app<AuthPreferences>().cardId;
    try {
      emit(SedingOtpPinCode(otpCardResInfo));
      OtpPinSetRes otpPinSetRes;
      otpPinSetRes = await bloc.idRepository.otpPinSet(cardId);
      emit(CodeSentSuccessfully(res: otpPinSetRes));
    } on DioException catch (e) {
      emit(OtpError(otpCardResInfo, e.errMessage));
    } catch (e) {
      emit(OtpError(otpCardResInfo, genericErrorMsg));
    }
  }
}

class SetUserPin extends IdEvent {
  SetUserPinReq? setUserPinReq;

  SetUserPin(this.setUserPinReq);

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    final setUserPinInfo = bloc.state.setUserPin;
    final genericErrorMsg = "Error setting user pin. Please try again";
    try {
      emit(SettingUserPin(setUserPinInfo));
      bool setPinRes;
      setPinRes = await bloc.idRepository.setUserPin(setUserPinReq!);
      emit(UserPinSetSuccessfully(res: setPinRes));
    } on DioException catch (e) {
      emit(SetUserPinError(setUserPinInfo, e.errMessage));
    } catch (e) {
      emit(SetUserPinError(setUserPinInfo, genericErrorMsg));
    }
  }
}

class GenerateSessionId extends IdEvent {
  GenerateSessionId();

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    final sessionId = bloc.state.sessionIdRes;
    const genericErrorMsg = "Error generating session ID!";
    try {
      emit(GeneatingSessionId(sessionId));
      final pref = app<AuthPreferences>();

      SessionIdRes sessionRes;
      sessionRes = await bloc.idRepository.generateSessionId(pref.cardPan);

      pref.sessionId = sessionRes.sessionId ?? "";

      emit(SessionIdGeneratedSuccessfully(sessionRes: sessionRes));
    } on DioException catch (e) {
      Logger().i(e);
      emit(GenerateSessionIdError(sessionId, e.errMessage));
    } catch (e) {
      Logger().i(e);
      emit(GenerateSessionIdError(sessionId, genericErrorMsg));
    }
  }
}

class ResetIdBloc extends IdEvent {
  ResetIdBloc();

  @override
  Future<void> handle(IdBloc bloc, Emitter emit) async {
    emit(IdStateIntitial());
  }
}
