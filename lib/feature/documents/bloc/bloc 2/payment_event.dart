import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_bloc.dart';
import 'package:logger/logger.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  Future<void> handle(PaymentBloc bloc, Emitter emit);

  @override
  List<Object> get props => [];
}

class FetchTransactions extends PaymentEvent {
  final int page;
  final int size;
  final String cardId;

  FetchTransactions({
    required this.page,
    this.size = 10000,
    required this.cardId,
  });

  @override
  Future<void> handle(PaymentBloc bloc, Emitter emit) async {
    final props = bloc.state.stateProps;
    try {
      if (page == 1) {
        emit(LoadingTransactions(props));
      } else {
        emit(LoadingMoreTransactions(props));
      }

      final pref = app<AuthPreferences>();
      final String userId;
      userId = pref.userId;
      final transResponse = await bloc.repository.fetchCardTransaction(
        page: page,
        size: size,
        userId: userId,
        cardId: cardId,
      );

      if (page == 1) {
        final newList = [...?transResponse.data?.data];
        final newProps =
            props.copyWith(transactions: newList, response: transResponse);
        emit(FetchTransactionsSuccessful(newProps));
      } else {
        final newList = [...?transResponse.data?.data];
        props
          ..updateTransactionsList(newList)
          ..updateResponse(transResponse);
        emit(FetchTransactionsSuccessful(props));
      }
    } on DioException catch (e) {
      Logger().i(e);
      emit(PaymentError(e.errMessage, props));
    } catch (e) {
      Logger().i(e);
      emit(PaymentError("Error fetching transaction.", props));
    }
  }
}

class ResetPaymentBloc extends PaymentEvent {
  ResetPaymentBloc();

  @override
  Future<void> handle(PaymentBloc bloc, Emitter emit) async {
    emit(PaymentInitial());
  }
}
