import 'package:dio/dio.dart';
import 'package:id_banc_mobile/core/dto/login_response/login_response.dart';

typedef TokenRefreshCallBack = Future<LoginResponse> Function(
    String refreshToken);
    

abstract class HttpServiceContract {
  Dio get dio;

  Dio get tokenDio;

  lock();

  unlock();

  setRefreshTokenHandler(TokenRefreshCallBack refreshCallBack);

  setCurrentUser(String authToken, [String refreshToken, DateTime expiresIn]);

  removeCurrentUser();

  // setCurrentDevice(DeviceModel activeDevice);

  setActiveProfile(String profileID);

  clearActiveProfile();
}
