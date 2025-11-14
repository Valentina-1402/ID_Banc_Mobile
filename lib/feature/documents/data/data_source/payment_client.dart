import 'package:id_banc_mobile/core/api/services/id_service.dart';
import 'package:id_banc_mobile/core/api/services/payment_service.dart';
import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';

class PaymentClient {
  PaymentService paymentService;

  PaymentClient(this.paymentService);

  Future<CardTransactionHistoryRes> fetchCardTransaction({
    required int page,
    required int size,
    required String cardId,
    required String userId,
  }) async {
    try {
      final response = await paymentService.fetchCardTransaction(
          cardId: cardId, page: page, size: size, userId: userId);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
