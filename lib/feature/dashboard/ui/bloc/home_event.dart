import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/logger/init_logger.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_state.dart';
import 'package:logger/logger.dart';

abstract class HomeEvent with AppLogger {
  handle(HomeBloc bloc, Emitter<HomeState> emit);
}

class FetchAvailableCustomerIds extends HomeEvent {
  FetchAvailableCustomerIds();

  @override
  Future<void> handle(HomeBloc bloc, Emitter emit) async {
    final customerUser = bloc.state.customerCardResponse;
    const genericErrorMsg = "Error fetching customer cards!";
    try {
      emit(FetchingAvailableCards(customerUser));
      final pref = app<AuthPreferences>();
      final String userId;
      userId = pref.userId;
      CustomerCardResponse customerCardResponse;

      customerCardResponse = await bloc.homeRepository.fetchCustomerId(userId);
      pref.cardId = customerCardResponse.data!.first.cardId ?? "";
      pref.cardPan = customerCardResponse.data!.first.cardPan ?? "";

      emit(FetchedCardSuccessfully(res: customerCardResponse));
    } on DioException catch (e) {
      Logger().i(e);
      emit(FetchCardError(customerUser, e.errMessage));
    } catch (e) {
      Logger().i(e);
      emit(FetchCardError(customerUser, genericErrorMsg));
    }
  }
}

// class GenerateSessionId extends HomeEvent {
//   GenerateSessionId();

//   @override
//   Future<void> handle(HomeBloc bloc, Emitter emit) async {
//     final sessionId = bloc.state.sessionIdRes;
//     const genericErrorMsg = "Error generating session ID!";
//     try {
//       emit(GeneatingSessionId(sessionId));
//       final pref = app<AuthPreferences>();

//       SessionIdRes sessionRes;
//       sessionRes = await bloc.homeRepository.generateSessionId(pref.cardPan);

//       pref.sessionId = sessionRes.sessionId ?? "";

//       emit(SessionIdGeneratedSuccessfully(sessionRes: sessionRes));
//     } on DioException catch (e) {
//       Logger().i(e);
//       emit(GenerateSessionIdError(sessionId, e.errMessage));
//     } catch (e) {
//       Logger().i(e);
//       emit(GenerateSessionIdError(sessionId, genericErrorMsg));
//     }
//   }
// }

class ResetHomeBloc extends HomeEvent {
  @override
  handle(HomeBloc bloc, Emitter<HomeState> emit) async {
    emit(HomeState.initial());
  }
}
