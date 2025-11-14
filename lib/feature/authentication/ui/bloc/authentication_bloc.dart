import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/bvn_response/bvn_response.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/dto/liveness_response/liveness_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/me_response.dart';
import 'package:id_banc_mobile/core/dto/login_response/user.dart';
import 'package:id_banc_mobile/core/dto/nin_response/nin_response.dart';
import 'package:id_banc_mobile/core/dto/signup_response/signup_response.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:id_banc_mobile/feature/authentication/data/repository/auth_repository.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:logger/logger.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthenticationRepository authRepository;

  AuthenticationBloc(this.authRepository) : super(UnAuthenticated()) {
    on<AuthenticationEvent>((event, emit) => event.handle(this, emit));
  }
}
