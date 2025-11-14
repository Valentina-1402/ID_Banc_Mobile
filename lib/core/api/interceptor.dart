import 'dart:io';

import 'package:dio/dio.dart';
import 'package:id_banc_mobile/core/api/endpoints.dart';
import 'package:id_banc_mobile/core/api/exceptions/exceptions.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:logger/logger.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class ApiInterceptor extends Interceptor {
  final Dio dio;
  final Dio tokenDio;

  final AuthPreferences pref;

  ApiInterceptor(this.dio, this.tokenDio) : pref = app<AuthPreferences>();

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      /// CHECK IF EXPIRY DATE IS VALID
      final expiryTime = pref.expirationDuration;
      if (expiryTime > 0) {
        final expiryToDate =
            DateTime.fromMillisecondsSinceEpoch(expiryTime * 1000);
        final minutesToExpiry =
            expiryToDate.toLocal().difference(DateTime.now()).inMinutes;

        if (minutesToExpiry < 30) {
          await refreshToken();
        }
      }
      final accessToken = pref.accessToken;
      if (accessToken.isNotEmpty) {
        options.headers["Authorization"] = "Bearer $accessToken";
      }
      return handler.next(options);
    } catch (e, _) {
      Logger().i("Error adding Token to request due to $e");
      rethrow;
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        throw (TimeOutException(err.requestOptions, err.response));
      case DioExceptionType.sendTimeout:
        throw (err);
      case DioExceptionType.receiveTimeout:
        throw (err);
      case DioExceptionType.badCertificate:
        throw (err);
      case DioExceptionType.badResponse:
        if (err.response?.statusCode == 401) {
          throw (UnauthorizedException(err.requestOptions, err.response));
        }
        throw (BadResponseException(err.requestOptions, err.response));
      case DioExceptionType.cancel:
        throw (err);
      case DioExceptionType.connectionError:
        throw (err);
      case DioExceptionType.unknown:
        if (err.error is SocketException) {
          throw (ConnectionException(err.requestOptions, err.response));
        }
        throw (UnknownErrorException(err.requestOptions, err.response));
    }
  }

  Future<void> refreshToken() async {
    try {
      final refreshToken = pref.refreshToken;
      if (refreshToken.isEmpty) return;
      Response response = await tokenDio.post(
        Endpoints.refreshToken,
        data: {"refresh_token": refreshToken},
      );
      if (successCodes.containsKey(response.statusCode)) {
        final map = response.data;
        final user = UserAccount.fromMap(map['data']);
        pref.accessToken = user.accessToken.value;
        pref.refreshToken = user.refreshToken.value;
        pref.userAccount = user;
      } else {
        Logger().i("Refresh token not found.");
      }
    } on DioException catch (_) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
