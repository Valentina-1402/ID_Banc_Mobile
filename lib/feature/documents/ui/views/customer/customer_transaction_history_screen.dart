// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/core/widgets/app_network_image.dart';
import 'package:id_banc_mobile/core/widgets/shimmer_list_item.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_event.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_transaction_history_detail_screen.dart';

class CustomerTransactionHistorySceeen extends StatefulWidget {
  const CustomerTransactionHistorySceeen({super.key, required this.cardId});

  static const route = 'customer_transaction_history_screen';

  final String cardId;

  @override
  State<CustomerTransactionHistorySceeen> createState() =>
      _CustomerTransactionHistorySceeenState();
}

class _CustomerTransactionHistorySceeenState
    extends State<CustomerTransactionHistorySceeen> {
  final TextEditingController _searchController = TextEditingController();

  late PaymentBloc _paymentBloc;
  late List<TransHistoryData> _transactions;

  void _fetchAllTransactions() {
    _paymentBloc.add(FetchTransactions(page: 1, cardId: widget.cardId));
  }

  @override
  void initState() {
    _paymentBloc = context.read<PaymentBloc>();
    _transactions =
        List.from(_paymentBloc.state.stateProps.filteredTransactions);
    _fetchAllTransactions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Transactions",
        action: [
          SizedBox(
            width: 50,
            child: GestureDetector(
              onTap: () => {},
              child: SvgPicture.asset(SvgAssets.filterIcon),
            ),
          )
        ],
      ),
      body: BlocConsumer<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state is PaymentError) {
            MyApp.of(context)?.hideLoaderOverLay();
            // app<MessageService>().showError(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          // final allTransaction = state.stateProps.filteredTransactions;
          // final response = state.stateProps.cardTransactionHistoryRes;

          // final transactionsToShow = allTransaction.take(5).toList();
          // String? lastDate;

          if (state is LoadingTransactions ||
              state is LoadingPendingTransactions) {
            return Padding(
              padding: EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // _header,
                  Expanded(
                    child: ListView.builder(
                      itemCount: 20,
                      padding: EdgeInsets.only(top: 8),
                      itemBuilder: (context, index) {
                        return ShimmerListItem();
                      },
                    ),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 24),
            child: Column(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SearchField(
                      searchController: _searchController,
                      hint: "Search transactions",
                      // focusNode: _searchFocusNode,
                      padding: EdgeInsets.only(top: 8),
                      onChange: (str) => _filterTransaction(str),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // AppText(
                    //   "January 24th, 2024",
                    //   size: 13,
                    //   weight: FontWeight.w700,
                    //   color: kDarkGreyTextColor,
                    // ),
                    // SizedBox(height: 20),
                    ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: _transactions.length,
                      padding: EdgeInsets.zero,
                      separatorBuilder: (context, index) =>
                          Divider(thickness: 0.5, color: kBorderColor),
                      itemBuilder: (context, index) {
                        final item = _transactions[index];
                        final amountColor =
                            item.amount! < 0 ? Colors.red : kPrimaryColor2;
                        return GestureDetector(
                          onTap: () {
                            app<AppNavigator>().pushNamed(
                              CustomerTransactionHistoryDetailScreen.route,
                              arguments: {'transHistoryData': item},
                            );
                          },
                          child: ListTile(
                            leading: AppNetworkImage(
                                imgUrl: "",
                                title: item.customerName,
                                size: 48,
                                isCircular: false,
                                borderRadius: 8),
                            title: AppText(item.memo!,
                                size: 14,
                                weight: FontWeight.w600,
                                color: kContrastColor),
                            subtitle: AppText(
                              item.getFormattedCreatedAt2(),
                              size: 13,
                              weight: FontWeight.w500,
                              color: kGreySubColor,
                            ),
                            horizontalTitleGap: 20,
                            trailing: Text.rich(
                              TextSpan(
                                text: item.amount.toString(),
                                style: TextStyle(
                                  fontFamily: 'Rethink Sans',
                                  color: amountColor,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                                children: [
                                  TextSpan(
                                    text: ".00",
                                    style: TextStyle(
                                      color: amountColor,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // onTap: () => _onTileTapped(item),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 0, horizontal: 0),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _filterTransaction(String? str) {
    if (str?.isNotEmpty == true) {
      _transactions = _paymentBloc.state.stateProps.filteredTransactions
          .where((transaction) {
        return transaction.memo.value
            .toLowerCase()
            .contains(str!.toLowerCase());
      }).toList();
    } else {
      _transactions =
          List.from(_paymentBloc.state.stateProps.filteredTransactions);
    }
    setState(() {});
  }
}

class TransactionHistoryWidget extends StatefulWidget {
  const TransactionHistoryWidget({
    super.key,
    required this.items,
  });

  final List<CustomerTransactionHistoryModel> items;

  @override
  State<TransactionHistoryWidget> createState() =>
      _TransactionHistoryWidgetState();
}

class _TransactionHistoryWidgetState extends State<TransactionHistoryWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "January 24th, 2024",
          size: 13,
          weight: FontWeight.w700,
          color: kDarkGreyTextColor,
        ),
        SizedBox(height: 20),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.items.length,
          padding: EdgeInsets.zero,
          separatorBuilder: (context, index) =>
              Divider(thickness: 0.5, color: kBorderColor),
          itemBuilder: (context, index) {
            final item = widget.items[index];
            return GestureDetector(
              onTap: () {
                item.onTap();
              },
              child: ListTile(
                leading: AppNetworkImage(
                    imgUrl: "",
                    title: item.title,
                    size: 48,
                    isCircular: false,
                    borderRadius: 8),
                title: AppText(item.title,
                    size: 14, weight: FontWeight.w600, color: kContrastColor),
                subtitle: AppText(item.subtitle,
                    size: 13, weight: FontWeight.w500, color: kGreySubColor),
                horizontalTitleGap: 20,
                trailing: Text.rich(
                  TextSpan(
                    text: item.amount,
                    style: TextStyle(
                      fontFamily: 'Rethink Sans',
                      color: kContrastColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    children: [
                      TextSpan(
                        text: ".00",
                        style: TextStyle(
                          color: kContrastColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                // onTap: () => _onTileTapped(item),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 0, horizontal: 0),
              ),
            );
          },
        ),
        SizedBox(height: 20),
      ],
    );
  }
}

List<BoxShadow> get _shadow {
  return [
    BoxShadow(
      color: kStrokeBorderColor,
      blurRadius: 16.0,
      offset: Offset(0, 2),
      spreadRadius: 0,
    ),
  ];
}

class CustomerTransactionHistoryModel {
  String title;
  String subtitle;
  String amount;
  VoidCallback onTap;

  CustomerTransactionHistoryModel({
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.onTap,
  });
}
