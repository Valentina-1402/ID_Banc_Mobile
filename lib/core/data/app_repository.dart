
import 'package:id_banc_mobile/core/preferences/app_preference.dart';

class AppRepository {
  final AppPreferences preferences;

  AppRepository(this.preferences);

  Future<bool> hasOnboarded() async {
    return preferences.hasBoarded;
  }

  Future<void> setHasBoarded() async {
    preferences.hasBoarded = true;
  }
}
