
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';

abstract class PaymentServiceContract {
  Future<CardTransactionHistoryRes> fetchCardTransaction({
    required int page,
    required int size,
    required String cardId,
    required String userId,
  });

  // logout();
}
