import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:id_banc_mobile/core/bloc_observer.dart';
import 'package:id_banc_mobile/core/configs/env_config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/idbancmobile.dart';
import 'package:logger/logger.dart';

// void main() async {
//   await dotenv.load(fileName: Environment.envFile);

//   try {
//     final idbancApp = await IdBancMobileApp.initializeApp(
//       baseUrl: Environment.baseUrl,
//       webSocketUrl: Environment.webSocketUrl,
//     );

//     runApp(idbancApp);
//   } catch (e) {
//     Logger().i(e);
//   }
// }


void main() {
  runZonedGuarded(() async {
    await dotenv.load(fileName: Environment.envFile);
    try {
      final idbancApp = await IdBancMobileApp.initializeApp(
        baseUrl: Environment.baseUrl,
        webSocketUrl: Environment.webSocketUrl,
      );

      Bloc.observer = AppBlocObserver();

      runApp(idbancApp);
    } catch (e) {
      Logger().i(e);
    }
  }, (error, stackTrace) {
    Logger().i("An error occurred: $error");
    Logger().i("Stack trace: $stackTrace");
  });
}

