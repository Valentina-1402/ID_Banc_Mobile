import 'package:id_banc_mobile/core/dto/customer_id_response/customer_id_response.dart';
import 'package:id_banc_mobile/core/dto/signup_response/signup_response.dart';
import 'package:id_banc_mobile/core/models/id_registration_request.dart';

abstract class IdRegistrationServiceContract {
  Future<CustomerIdResponse> customerIdRegister(CustomerIdRegReq customereq);

  // logout();
}
