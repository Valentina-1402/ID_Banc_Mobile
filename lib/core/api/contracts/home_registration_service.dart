import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';

abstract class HomeRegistrationServiceContract {
  Future<CustomerCardResponse> fetchCustomerId(String ownerId);

  // logout();
}
