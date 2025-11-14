import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:id_banc_mobile/core/api/api_manager.dart';
import 'package:id_banc_mobile/core/api/services/authentication_service.dart';
import 'package:id_banc_mobile/core/api/services/home_service.dart';
import 'package:id_banc_mobile/core/api/services/id_service.dart';
import 'package:id_banc_mobile/core/api/services/payment_service.dart';
import 'package:id_banc_mobile/core/configs/app_config.dart';
import 'package:id_banc_mobile/feature/authentication/data/data_source/auth_client.dart';
import 'package:id_banc_mobile/feature/authentication/data/repository/auth_repository.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/data/data_source/home_client.dart';
import 'package:id_banc_mobile/feature/dashboard/data/repository/home_repository.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/data/data_source/id_client.dart';
import 'package:id_banc_mobile/feature/documents/data/data_source/payment_client.dart';
import 'package:id_banc_mobile/feature/documents/data/repository/id_repository.dart';
import 'package:id_banc_mobile/feature/documents/data/repository/payment_repository.dart';

class GlobalProvider extends StatelessWidget {
  const GlobalProvider({Key? key, required this.child, required this.appConfig})
      : super(key: key);

  final Widget child;
  final AppConfig appConfig;

  @override
  Widget build(BuildContext context) {
    final apiManager = ApiManager(baseUrl: appConfig.apiConfig.baseUrl);
    return MultiBlocProvider(
      providers: [
        RepositoryProvider.value(value: appConfig),
        BlocProvider(
          create: (_) => AuthenticationBloc(
            AuthenticationRepository(
                AuthenticationClient(AuthenticationService(apiManager))),
          ),
        ),
        BlocProvider(
          create: (_) => IdBloc(
            IdRepository(IdClient(IdService(apiManager))),
          ),
        ),
        BlocProvider(
          create: (_) => PaymentBloc(
            PaymentRepository(PaymentClient(PaymentService(apiManager))),
          ),
        ),
        BlocProvider(
          create: (_) => HomeBloc(
            HomeRepository(HomeClient(HomeService(apiManager))),
          ),
        ),
      ],
      child: Builder(builder: (context) {
        return BlocProvider(
          create: (_) =>
              HomeBloc(HomeRepository(HomeClient(HomeService(apiManager)))),
          lazy: false,
          child: child,
        );
      }),
    );
  }
}
