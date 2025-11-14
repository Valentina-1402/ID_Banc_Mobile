import 'dart:io';

import 'package:id_banc_mobile/core/api/services/home_service.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';

class HomeClient {
  HomeService homeService;

  HomeClient(this.homeService);

  Future<CustomerCardResponse> fetchCustomerId(String ownerId) async {
    try {
      final response = await homeService.fetchCustomerId(ownerId);

      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<SessionIdRes> generateSessionId(String value) async {
    try {
      final response = await homeService.generateSessionId(value);

      return response;
    } catch (e) {
      rethrow;
    }
  }
}
