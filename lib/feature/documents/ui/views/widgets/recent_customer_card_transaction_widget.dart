// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/dto/trans_history_res/trans_history_response.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_network_image.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_transaction_history_screen.dart';

class RecentCustomerCardTransactionWidget extends StatefulWidget {
  const RecentCustomerCardTransactionWidget({
    super.key,
    required this.items,
    required this.cardId,
  });

  final List<TransHistoryData> items;
  final String cardId;

  @override
  State<RecentCustomerCardTransactionWidget> createState() =>
      _RecentCustomerCardTransactionWidgetState();
}

class _RecentCustomerCardTransactionWidgetState
    extends State<RecentCustomerCardTransactionWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.75),
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Padding(
            //   padding: EdgeInsets.only(top: 24, left: 16),
            //   child: AppText(
            //     "January 24th, 2024",
            //     size: 13,
            //     weight: FontWeight.w700,
            //     color: kDarkGreyTextColor,
            //   ),
            // ),
            SizedBox(height: 20),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: widget.items.length,
              padding: EdgeInsets.zero,
              separatorBuilder: (context, index) =>
                  Divider(thickness: 0.5, color: kBorderColor, indent: 20),
              itemBuilder: (context, index) {
                final item = widget.items[index];
                final amountColor =
                    item.amount! < 0 ? Colors.red : kPrimaryColor2;
                return ListTile(
                  leading: AppNetworkImage(
                      imgUrl: "",
                      title: item.memo,
                      size: 48,
                      isCircular: false,
                      borderRadius: 8),
                  title: AppText(item.memo!,
                      size: 14, weight: FontWeight.w600, color: kContrastColor),
                  subtitle: AppText(item.getFormattedCreatedAt2(),
                      size: 13, weight: FontWeight.w500, color: kGreySubColor),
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
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 0, horizontal: 18),
                );
              },
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(
                  top: 24.0, bottom: 36.0, right: 48.0, left: 48.0),
              child: Button(
                title: "View all Transactions",
                asset: SvgAssets.viewTransactionIcon,
                onTap: () => app<AppNavigator>().pushNamed(
                  CustomerTransactionHistorySceeen.route,
                  arguments: {'cardId': widget.cardId},
                ),
              ),
            )
          ],
        ),
      ),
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

class RecentCustomerCardTransactionModel {
  String title;
  String subtitle;
  String amount;
  VoidCallback onTap;

  RecentCustomerCardTransactionModel({
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.onTap,
  });
}
