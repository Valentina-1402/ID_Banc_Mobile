import 'package:id_banc_mobile/core/dto/login_response/login_response.dart';

class AuthServiceState {}

class InitialAuthServiceState extends AuthServiceState {}

class ErrorAuthServiceState extends AuthServiceState {
  final dynamic error;
  ErrorAuthServiceState(this.error);
}

class UserModelAuthServiceState extends AuthServiceState {
  final LoginResponse user;
  UserModelAuthServiceState(this.user);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAuthServiceState &&
          runtimeType == other.runtimeType &&
          user == other.user;

  @override
  int get hashCode => user.hashCode;
}
