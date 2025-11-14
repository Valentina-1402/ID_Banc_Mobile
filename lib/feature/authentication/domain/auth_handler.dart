// ignore_for_file: prefer_const_constructors

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/preferences/app_preference.dart';
import 'package:id_banc_mobile/core/preferences/auth_preference.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';

class AuthHandler {
  static void logOut(BuildContext context) {
    MyApp.of(context)?.showLoaderOverlay("Signing out...");
    Future.delayed(Duration(seconds: 3), () {
      MyApp.of(context)?.hideLoaderOverLay();
      context.read<AuthenticationBloc>().add(SignOut());
      context.read<HomeBloc>().add(ResetHomeBloc());
      context.read<PaymentBloc>().add(ResetPaymentBloc());
      context.read<IdBloc>().add(ResetIdBloc());
      app<AuthPreferences>().clearAppPref();
      // app<AppPreferences>().clearAppPref();
      app<AppNavigator>().pushReplacementNamed(SignInScreen.route);
    });
  }
}
