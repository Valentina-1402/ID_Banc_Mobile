import 'dart:async';

import 'package:id_banc_mobile/core/api/api_manager.dart';
import 'package:id_banc_mobile/core/api/contracts/id_registration_service.dart';
import 'package:id_banc_mobile/core/api/endpoints.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/scan_to_pay_res.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/core/logger/init_logger.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/core/models/charge_card_req.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';
import 'package:logger/logger.dart';

Logger _log = Logger();

class IdService with AppLogger implements IdRegistrationServiceContract {
  final ApiManager apiManager;

  IdService(this.apiManager);

  @override
  Future<CustomerIdResponse> customerIdRegister(
      CustomerIdRegReq registerRequest) async {
    try {
      final response = await apiManager.post(
        Endpoints.customerId,
        body: registerRequest.toJson(),
      );
      return CustomerIdResponse.fromJson(response['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<ChargeCardNfcRes> scanToPay(ChargeCardReq chargeCardReq) async {
    try {
      final response = await apiManager.post(
        Endpoints.chargeCard,
        body: chargeCardReq.toJson(),
      );
      return ChargeCardNfcRes.fromJson(response['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<OrganizationInfoRes> orgCardScheme(String cardNumber) async {
    try {
      final response = await apiManager.get(
        Endpoints.orgCardScheme(cardNumber),
      );
      return OrganizationInfoRes.fromJson(response['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<FreezeCardRes> freezeCard(String cardId, bool freeze) async {
    try {
      final response = await apiManager.post(
        Endpoints.freezeCard,
        body: {
          "cardId": cardId,
          "freezeWallet": freeze,
        },
      );
      return FreezeCardRes.fromJson(response['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<OtpPinSetRes> otpPinSet(String cardId) async {
    try {
      final response = await apiManager.post(
        Endpoints.setCardPin(cardId),
        body: {
          "cardId": cardId,
        },
      );
      return OtpPinSetRes.fromJson(response['data']);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> setUserPin(SetUserPinReq setUserPinReq) async {
    try {
      final response = await apiManager.post(
        Endpoints.setUserPin,
        body: setUserPinReq.toJson(),
      );
      return response['data']['success'] ?? false;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<CardTransactionHistoryRes> fetchCardTransaction({
    required int page,
    required int size,
    required String cardId,
    required String userId,
    OrderType orderType = OrderType.NEWEST_FIRST,
  }) async {
    try {
      final completer = Completer<CardTransactionHistoryRes>();
      final response = await apiManager.get(
        Endpoints.customerCardTransaction(userId, cardId),
        param: {
          "pageSize": size,
          "pageNumber": page,
          "order": orderType == OrderType.NEWEST_FIRST
              ? "NEWEST_FIRST"
              : "OLDEST_FIRST",
        },
      );
      final transResponse =
          CardTransactionHistoryRes.fromJson(response["data"]);
      completer.complete(transResponse);
      return completer.future;
    } catch (e) {
      rethrow;
    }
  }

  Future<SessionIdRes> generateSessionId(String value) async {
    try {
      final response = await apiManager.post(
        Endpoints.sessionId,
        body: {'accountNumberOrCardPan': value},
      );

      final session = SessionIdRes.fromJson(response["data"]);
      return session;
    } catch (e) {
      rethrow;
    }
  }
}

enum OrderType {
  NEWEST_FIRST,
  OLDEST_FIRST,
}
