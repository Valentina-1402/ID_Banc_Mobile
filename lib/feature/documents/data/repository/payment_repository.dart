import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/feature/documents/data/data_source/payment_client.dart';

class PaymentRepository {
  final PaymentClient client;

  PaymentRepository(this.client);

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
}
