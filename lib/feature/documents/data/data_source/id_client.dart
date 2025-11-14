import 'package:id_banc_mobile/core/api/services/id_service.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/scan_to_pay_res.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/core/models/charge_card_req.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';

class IdClient {
  IdService authService;

  IdClient(this.authService);

  Future<CustomerIdResponse> customerIdRegister(
      CustomerIdRegReq request) async {
    try {
      final response = await authService.customerIdRegister(request);

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<ChargeCardNfcRes> scanToPay(ChargeCardReq request) async {
    try {
      final response = await authService.scanToPay(request);

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<OrganizationInfoRes> orgCardScheme(String cardNumber) async {
    try {
      final response = await authService.orgCardScheme(cardNumber);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<FreezeCardRes> freezeCard(String cardId, bool freeze) async {
    try {
      final response = await authService.freezeCard(cardId, freeze);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<OtpPinSetRes> otpPinSet(String cardId) async {
    try {
      final response = await authService.otpPinSet(cardId);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> setUserPin(SetUserPinReq setUserPinReq) async {
    try {
      final response = await authService.setUserPin(setUserPinReq);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<CardTransactionHistoryRes> fetchCardTransaction({
    required int page,
    required int size,
    required String cardId,
    required String userId,
  }) async {
    try {
      final response = await authService.fetchCardTransaction(
          cardId: cardId, page: page, size: size, userId: userId);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<SessionIdRes> generateSessionId(String value) async {
    try {
      final response = await authService.generateSessionId(value);

      return response;
    } catch (e) {
      rethrow;
    }
  }
}
