import 'package:bloc/bloc.dart';
import 'package:id_banc_mobile/core/core.dart';

class AppBlocObserver extends BlocObserver with AppLogger {
  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);
    log.i(transition);
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    log.e(error);
    super.onError(bloc, error, stackTrace);
  }
}
