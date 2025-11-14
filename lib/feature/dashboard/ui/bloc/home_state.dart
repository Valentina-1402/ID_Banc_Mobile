import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';

class HomeState {
  CustomerCardResponse? customerCardResponse;
  SessionIdRes? sessionIdRes;

  HomeState({
    this.customerCardResponse,
    this.sessionIdRes,
  });

  HomeState.initial() : this(customerCardResponse: null, sessionIdRes: null);

  HomeState copyWith({
    CustomerCardResponse? customerCardResponse,
    SessionIdRes? sessionIdRes,
  }) {
    return HomeState(
      customerCardResponse: customerCardResponse ?? this.customerCardResponse,
      sessionIdRes: sessionIdRes ?? this.sessionIdRes,
    );
  }
}

class FetchingAvailableCards extends HomeState {
  CustomerCardResponse? res;

  FetchingAvailableCards(this.res) : super(customerCardResponse: res);
}

// class GeneatingSessionId extends HomeState {
//   SessionIdRes? res;

//   GeneatingSessionId(this.res) : super(sessionIdRes: res);
// }

class FetchedCardSuccessfully extends HomeState {
  CustomerCardResponse? res;

  FetchedCardSuccessfully({required this.res})
      : super(customerCardResponse: res);
}

// class SessionIdGeneratedSuccessfully extends HomeState {
//   SessionIdRes? sessionRes;

//   SessionIdGeneratedSuccessfully({this.sessionRes})
//       : super(sessionIdRes: sessionRes);
// }

class FetchCardError extends HomeState {
  CustomerCardResponse? res;
  String errMsg;

  FetchCardError(
    this.res,
    this.errMsg,
  ) : super(customerCardResponse: res);
}

// class GenerateSessionIdError extends HomeState {
//   SessionIdRes? res;
//   String errMsg;

//   GenerateSessionIdError(
//     this.res,
//     this.errMsg,
//   ) : super(sessionIdRes: res);
// }
