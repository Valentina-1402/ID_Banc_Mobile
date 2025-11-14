import 'package:bloc/bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:id_banc_mobile/feature/documents/data/repository/id_repository.dart';

class IdBloc
    extends Bloc<IdEvent, IdState> {
  final IdRepository idRepository;

  IdBloc(this.idRepository) : super(UnAuthenticated()) {
    on<IdEvent>((event, emit) => event.handle(this, emit));
  }
}

