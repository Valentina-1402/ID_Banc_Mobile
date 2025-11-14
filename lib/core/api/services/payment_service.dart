import 'dart:async';

import 'package:id_banc_mobile/core/api/api_manager.dart';

import 'package:id_banc_mobile/core/api/contracts/payment_reg_service.dart';
import 'package:id_banc_mobile/core/api/endpoints.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/core/logger/init_logger.dart';
import 'package:logger/logger.dart';

Logger _log = Logger();

class PaymentService with AppLogger implements PaymentServiceContract {
  final ApiManager apiManager;

  PaymentService(this.apiManager);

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
}

enum OrderType {
  NEWEST_FIRST,
  OLDEST_FIRST,
}
