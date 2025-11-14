// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';

class CustomerTransactionHistoryDetailScreen extends StatefulWidget {
  const CustomerTransactionHistoryDetailScreen(
      {super.key, required this.transHistoryData});

  static const route = 'customer_transaction_history_detail_screen';

  final TransHistoryData transHistoryData;

  @override
  State<CustomerTransactionHistoryDetailScreen> createState() =>
      _CustomerTransactionHistoryDetailScreenState();
}

class _CustomerTransactionHistoryDetailScreenState
    extends State<CustomerTransactionHistoryDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(hasLeading: true),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 18, horizontal: 24),
        child: Column(children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Spacer(),
                AppText(
                  "Payment details",
                  weight: FontWeight.w700,
                  size: 14,
                  color: kLightGreyTextColor,
                ),
                SizedBox(height: 30),
                _ampuntPaid,
                SizedBox(height: 30),
                _paymentDetails,
                SizedBox(height: 30),
                _transactionId,
                // SizedBox(height: 10),
                // _reportIssue
              ],
            ),
          ),
        ]),
      ),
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

  Widget get _ampuntPaid {
    double positiveAmount = widget.transHistoryData.getPositiveAmount();
    return Container(
      // height: 86,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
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
            "Amount paid",
            weight: FontWeight.w400,
            size: 13,
            color: kLightGreyTextColor,
          ),
          // SizedBox(height: 15),
          HeadingText(
            "$currency${positiveAmount.moneyFormat}",
            fontFamily: Platform.isIOS ? "Rethink Sans" : 'Geist',
          ),
        ],
      ),
    );
  }

  Widget get _paymentDetails {
    return Container(
      // height: 86,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.75),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 5),
          AppText(
            "Paid to",
            weight: FontWeight.w500,
            size: 13,
            color: kDarkGreyTextColor,
          ),
          AppText(
            widget.transHistoryData.toAccount!.name!,
            weight: FontWeight.w600,
            size: 16,
          ),
          SizedBox(height: 10),
          AppText(
            "Paid by",
            weight: FontWeight.w500,
            size: 13,
            color: kDarkGreyTextColor,
          ),
          AppText(
            widget.transHistoryData.fromAccount!.name!,
            weight: FontWeight.w600,
            size: 16,
          ),
          SizedBox(height: 10),
          AppText(
            "Transaction Date",
            weight: FontWeight.w500,
            size: 13,
            color: kDarkGreyTextColor,
          ),
          AppText(
            widget.transHistoryData.getFormattedCreatedAt3(),
            weight: FontWeight.w600,
            size: 16,
          ),
          SizedBox(height: 10),
          AppText(
            "Transaction Memo",
            weight: FontWeight.w500,
            size: 13,
            color: kDarkGreyTextColor,
          ),
          AppText(
            widget.transHistoryData.memo!,
            weight: FontWeight.w600,
            size: 16,
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget get _transactionId {
    return Container(
      // height: 86,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.75),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            "Transaction ID",
            weight: FontWeight.w400,
            size: 13,
            color: kLightGreyTextColor,
          ),
          AppText(
            "#${widget.transHistoryData.shortTxRef}",
            weight: FontWeight.w600,
            size: 15,
          ),
        ],
      ),
    );
  }

  Widget get _reportIssue {
    return GestureDetector(
      onTap: () {},
      child: Container(
        // height: 86,
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
        decoration: BoxDecoration(
          color: kWhite,
          boxShadow: _shadow,
          border: Border.all(color: kBorderColor, width: 0.75),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              "Report an Issue",
              weight: FontWeight.w600,
              size: 15,
            ),
            Icon(CupertinoIcons.chevron_right, size: 16, color: kContrastColor),
          ],
        ),
      ),
    );
  }
}
