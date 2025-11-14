part of 'payment_bloc.dart';

class PaymentStateProps {
  CardTransactionHistoryRes? cardTransactionHistoryRes;
  List<TransHistoryData> filteredTransactions;

  PaymentStateProps({
    required this.cardTransactionHistoryRes,
    required this.filteredTransactions,
  });

  PaymentStateProps copyWith({
    CardTransactionHistoryRes? response,
    List<TransHistoryData>? transactions,
  }) {
    return PaymentStateProps(
      cardTransactionHistoryRes: response ?? cardTransactionHistoryRes,
      filteredTransactions: transactions ?? filteredTransactions,
    );
  }

  void updateTransactionsList(List<TransHistoryData> transactions) {
    filteredTransactions.addAll(transactions);
  }

  void updateResponse(CardTransactionHistoryRes response) {
    cardTransactionHistoryRes = response;
  }
}

class PaymentState extends Equatable {
  PaymentState(this.stateProps);

  final PaymentStateProps stateProps;

  @override
  List<Object> get props => [stateProps];
}

class PaymentInitial extends PaymentState {
  PaymentInitial()
      : super(PaymentStateProps(
            cardTransactionHistoryRes: null, filteredTransactions: []));
}

class LoadingTransactions extends PaymentState {
  final PaymentStateProps newProps;

  LoadingTransactions(this.newProps) : super(newProps);
}

class LoadingFilterTransactions extends PaymentState {
  final PaymentStateProps newProps;

  LoadingFilterTransactions(this.newProps) : super(newProps);
}

class LoadingMoreTransactions extends PaymentState {
  final PaymentStateProps newProps;

  LoadingMoreTransactions(this.newProps) : super(newProps);
}

class LoadingPendingTransactions extends PaymentState {
  final PaymentStateProps newProps;

  LoadingPendingTransactions(this.newProps) : super(newProps);
}

class FetchPendingTransactionsSuccessful extends PaymentState {
  final PaymentStateProps newProps;

  FetchPendingTransactionsSuccessful(this.newProps) : super(newProps);
}

class FetchTransactionsSuccessful extends PaymentState {
  final PaymentStateProps newProps;

  FetchTransactionsSuccessful(this.newProps) : super(newProps);
}

class FilterSuccessful extends PaymentState {
  final PaymentStateProps newProps;

  FilterSuccessful(this.newProps) : super(newProps);
}


class FetchingTransactionItem extends PaymentState {
  final PaymentStateProps newProps;

  FetchingTransactionItem(this.newProps) : super(newProps);
}

class FetchTransactionItemError extends PaymentState {
  final String errMsg;
  final PaymentStateProps newProps;

  FetchTransactionItemError(this.errMsg, this.newProps) : super(newProps);
}

class PaymentError extends PaymentState {
  final String errMsg;
  final PaymentStateProps newProps;

  PaymentError(this.errMsg, this.newProps) : super(newProps);
}
