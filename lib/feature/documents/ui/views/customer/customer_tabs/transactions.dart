// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_bloc.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_transaction_history_detail_screen.dart';

import '../../../../../../core/core.dart';

class TransactionsTab extends StatefulWidget {
  const TransactionsTab({super.key});

  @override
  State<TransactionsTab> createState() => _TransactionsTabState();
}

class _TransactionsTabState extends State<TransactionsTab> {
  late PaymentBloc _paymentBloc;
  late List<TransHistoryData> _transactions;

  @override
  void initState() {
    _paymentBloc = context.read<PaymentBloc>();
    _transactions =
        List.from(_paymentBloc.state.stateProps.filteredTransactions);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          if (_transactions.isEmpty)
            _recentCardTrasanctionsEmpty
          else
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
                    item.amount! < 0 ? kAmountRedColor : kAmountGreenColor;
                final asset =
                    item.amount! < 0 ? SvgAssets.arrowOut : SvgAssets.arrowIn;

                double positiveAmount = item.getPositiveAmount();

                return ListTile(
                  leading: CircularContainer(
                      asset: asset, assetSize: 9, color: amountColor, size: 29),
                  title: AppText(
                    "$currency${positiveAmount.moneyFormat}",
                    weight: FontWeight.w600,
                    size: 14,
                    fontFamily: Platform.isIOS ? "Rethink Sans" : 'Geist',
                  ),
                  subtitle: AppText(item.memo!,
                      size: 10, weight: FontWeight.w300, color: kGreySubColor),
                  horizontalTitleGap: 1,
                  trailing: AppText(item.getFormattedCreatedAt2(),
                      size: 12, weight: FontWeight.w400, color: kIconColor),
                  onTap: () {
                    app<AppNavigator>().pushNamed(
                      CustomerTransactionHistoryDetailScreen.route,
                      arguments: {'transHistoryData': item},
                    );
                  },
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 0, horizontal: 0),
                );
              },
            ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget get _recentCardTrasanctionsEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(24, 20, 12, 16),
          decoration: BoxDecoration(
            color: kWhite,
            boxShadow: _shadow,
            border: Border.all(color: kBorderColor, width: 0.75),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                "No Transactions Yet",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              SizedBox(height: 2),
              AppText(
                "When you spend, we will display the details here.",
                size: 13,
                color: kLightGreyColor,
              ),
            ],
          ),
        ),
      ],
    );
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
}
