// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';

class TransactionHistoryDetailScreen extends StatefulWidget {
  const TransactionHistoryDetailScreen({super.key});

  static const route = 'transaction_history_detail_screen';

  @override
  State<TransactionHistoryDetailScreen> createState() =>
      _TransactionHistoryDetailScreenState();
}

class _TransactionHistoryDetailScreenState
    extends State<TransactionHistoryDetailScreen> {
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
                SizedBox(height: 10),
                _paymentDetails,
                SizedBox(height: 10),
                _transactionId,
                SizedBox(height: 10),
                _reportIssue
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
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              HeadingText("-N46,000.00"),
            ],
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
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                "Paid to",
                weight: FontWeight.w500,
                size: 13,
                color: kDarkGreyTextColor,
              ),
              AppText(
                "Shoprite",
                weight: FontWeight.w600,
                size: 16,
              ),
            ],
          ),
          Divider(thickness: 0.5, color: kBorderColor),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                "Paid by",
                weight: FontWeight.w500,
                size: 13,
                color: kDarkGreyTextColor,
              ),
              AppText(
                "Oluwafemi Fashikun",
                weight: FontWeight.w600,
                size: 16,
              ),
            ],
          ),
          Divider(thickness: 0.5, color: kBorderColor),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                "Date & Time",
                weight: FontWeight.w500,
                size: 13,
                color: kDarkGreyTextColor,
              ),
              AppText(
                "24th January, 2023, 8:00 PM",
                weight: FontWeight.w600,
                size: 16,
              ),
            ],
          ),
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
            "Shoprite",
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
