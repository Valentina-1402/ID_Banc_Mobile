import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/bloc_observer.dart';
import 'package:id_banc_mobile/core/configs/api_config.dart';
import 'package:id_banc_mobile/core/configs/app_config.dart';
import 'package:id_banc_mobile/core/data/app_repository.dart';
import 'package:id_banc_mobile/core/global_provider.dart';
import 'package:id_banc_mobile/core/logger/init_logger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/preferences/app_preference.dart';
import 'package:id_banc_mobile/core/preferences/auth_preference.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in/welcome_back.dart';
import 'package:id_banc_mobile/feature/home/ui/views/onboarding_screen.dart';
import 'package:id_banc_mobile/main.dart';

import 'feature/authentication/ui/views/sign_in.dart';

class IdBancMobileApp with AppLogger {
  static Future<Widget> initializeApp({
    required String baseUrl,
    required String webSocketUrl,
    bool isProduction = false,
    String appName = "IdBancMobile",
  }) async {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    final apiConfig = ApiConfig.make(
      baseUrl,
      webSocketUrl: webSocketUrl,
      apiDebugMode: !isProduction,
    );

    final appConfig = AppConfig(
      apiConfig: apiConfig,
      appName: appName,
      isProductionMode: isProduction,
    );

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    await setupServices();

    Bloc.observer = AppBlocObserver();

    final hasBoarded = app<AppPreferences>().hasBoarded;
    final lastUser = app<AuthPreferences>().accessToken;
    String initialRoute = "";

    if (hasBoarded) {
      initialRoute =
          lastUser.isNotEmpty ? WelcomeBackScreen.route : SignInScreen.route;
    } else {
      initialRoute = OnboardingScreen.route;
    }
    final lastRoute = app<AppPreferences>().onboardingLastRoute;

    final idbancApp = RepositoryProvider.value(
      value: AppRepository(AppPreferences()),
      child: GlobalProvider(
        appConfig: appConfig,
        child: MyApp(
          initialRoute: initialRoute,
          continueOnboardingScreen: lastRoute,
        ),
      ),
    );

    return idbancApp;
  }
}
