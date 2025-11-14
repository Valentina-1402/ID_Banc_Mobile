import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/scan_to_pay_res.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/core/models/charge_card_req.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';
import 'package:id_banc_mobile/feature/documents/data/data_source/id_client.dart';

class IdRepository {
  final IdClient client;

  IdRepository(this.client);

  Future<CustomerIdResponse> customerIdRegister(
      CustomerIdRegReq request) async {
    try {
      return client.customerIdRegister(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<ChargeCardNfcRes> scanToPay(ChargeCardReq request) async {
    try {
      return client.scanToPay(request);
    } catch (e) {
      rethrow;
    }
  }

  Future<OrganizationInfoRes> orgCardScheme(String cardNumber) async {
    try {
      return client.orgCardScheme(cardNumber);
    } catch (e) {
      rethrow;
    }
  }

  Future<FreezeCardRes> freezeCard(String cardId, bool freeze) async {
    try {
      return client.freezeCard(cardId, freeze);
    } catch (e) {
      rethrow;
    }
  }

  Future<OtpPinSetRes> otpPinSet(String cardId) async {
    try {
      return client.otpPinSet(cardId);
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> setUserPin(SetUserPinReq setUserPinReq) async {
    try {
      return client.setUserPin(setUserPinReq);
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
      return client.fetchCardTransaction(
          page: page, size: size, cardId: cardId, userId: userId);
    } catch (e) {
      rethrow;
    }
  }

  Future<SessionIdRes> generateSessionId(String value) async {
    try {
      return client.generateSessionId(value);
    } catch (e) {
      rethrow;
    }
  }
}
