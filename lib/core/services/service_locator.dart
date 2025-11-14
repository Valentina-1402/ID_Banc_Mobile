import 'package:get_it/get_it.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/growthbook_plugin.dart';

final app = GetIt.instance;

/// Adds all globally available services to service locator
Future<void> setupServices() async {
  app
    ..registerLazySingleton(() => PreferenceService())
    ..registerLazySingleton(() => AppNavigator())
    ..registerLazySingleton(() => const MessageService())
    ..registerLazySingleton(() => AuthPreferences())
    ..registerLazySingleton(() => const AppPreferences());

  await app<PreferenceService>().initialize();
  // await GrowthBookPlugin.initialize();
}
