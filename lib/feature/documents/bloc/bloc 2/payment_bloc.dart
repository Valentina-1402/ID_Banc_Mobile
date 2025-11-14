import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_event.dart';
import 'package:id_banc_mobile/feature/documents/data/repository/payment_repository.dart';
import 'package:logger/logger.dart';

part 'payment_state.dart';

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository repository;

  PaymentBloc(this.repository) : super(PaymentInitial()) {
    on<PaymentEvent>((event, emit) => event.handle(this, emit));
  }
}
