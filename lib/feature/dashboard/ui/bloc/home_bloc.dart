import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/data/repository/home_repository.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_event.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;

  HomeBloc(this.homeRepository) : super(HomeState.initial()) {
    on<HomeEvent>((event, emit) => event.handle(this, emit));
  }
}
