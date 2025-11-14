import 'package:id_banc_mobile/core/api/api_manager.dart';
import 'package:id_banc_mobile/core/api/contracts/home_registration_service.dart';
import 'package:id_banc_mobile/core/api/endpoints.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/logger/init_logger.dart';
import 'package:logger/logger.dart';

Logger _log = Logger();

class HomeService with AppLogger implements HomeRegistrationServiceContract {
  final ApiManager apiManager;

  HomeService(this.apiManager);

  Future<CustomerCardResponse> fetchCustomerId(String ownerId) async {
    try {
      final response = await apiManager.get(
        Endpoints.allCustomerCards(ownerId),
      );

      final customerRed = CustomerCardResponse.fromJson(response["data"]);
      return customerRed;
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
