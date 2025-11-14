import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/user_account/views/widgets/manager_account_types.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MAkeInvoicePaymentSheet extends StatefulWidget {
  const MAkeInvoicePaymentSheet({super.key});

  @override
  State<MAkeInvoicePaymentSheet> createState() =>
      _MAkeInvoicePaymentSheetState();
}

class _MAkeInvoicePaymentSheetState extends State<MAkeInvoicePaymentSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => app<AppNavigator>().pop(),
                      child: Row(
                        children: [
                          Icon(
                            Icons.chevron_left_sharp,
                            size: 30,
                            color: kBackButtonColor,
                            semanticLabel: "Back button",
                          ),
                          AppText(
                            "Back",
                            color: kBackButtonColor,
                            size: 15,
                            weight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    AppText("Confirm Payment",
                        size: 15, weight: FontWeight.w600),
                    SizedBox(width: 20, height: 20),
                  ],
                ),
                SizedBox(height: 30),
                HeadingText("You are about to pay", size: 18),
                SizedBox(height: 30),
                AppText("Amount", color: kDarkGreyTextColor),
                // SizedBox(height: 5),
                HeadingText("N500.00", size: 32),
                SizedBox(height: 20),
                AppText("For",
                    color: kLightGreyTextColor,
                    size: 14,
                    weight: FontWeight.w500),
                SizedBox(height: 5),
                AppText("Security Levy", size: 15, weight: FontWeight.w500),
                SizedBox(height: 20),
                AppText("Payment from",
                    color: kLightGreyTextColor,
                    size: 14,
                    weight: FontWeight.w500),
                SizedBox(height: 5),
                Text.rich(
                  TextSpan(
                    text: "Mapple Wood ID ",
                    style: TextStyle(
                      fontFamily: 'Rethink Sans',
                      color: kContrastColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(
                        text: "(Bal: N200.00)",
                        style: TextStyle(
                          color: kDarkGreyTextColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Row(
                  children: [
                    SvgPicture.asset(SvgAssets.balanceLow),
                    SizedBox(width: 5),
                    AppText("Your balance is low",
                        size: 14, weight: FontWeight.w500),
                  ],
                ),
                SizedBox(height: 10),
                AppText(
                    "You can still proceed to make payment with your available balance and pay the rest later",
                    size: 15,
                    weight: FontWeight.w400,
                    color: kDarkGreyTextColor),
                SizedBox(height: 50),
                AppButton.elevated(
                  text: "Pay 200",
                  onTap: () {},
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0, bottom: 15.0),
                  child: AppButton.outlined(
                    text: "Cancel",
                    onTap: () => app<AppNavigator>().pop(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
