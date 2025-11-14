import 'dart:io';

import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/feature/dashboard/data/data_source/home_client.dart';

class HomeRepository {
  final HomeClient client;

  HomeRepository(this.client);

  Future<CustomerCardResponse> fetchCustomerId(String ownerId) async {
    try {
      return client.fetchCustomerId(ownerId);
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
