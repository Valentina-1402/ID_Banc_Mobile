import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/due/make_invoice_payment_sheet.dart';

class SecurityLevyScreen extends StatefulWidget {
  const SecurityLevyScreen({super.key});

  static const route = 'security_levy_screen';

  @override
  State<SecurityLevyScreen> createState() => _SecurityLevyScreenState();
}

class _SecurityLevyScreenState extends State<SecurityLevyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(hasLeading: true, title: "Security Levy"),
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
                  "Invoice details",
                  weight: FontWeight.w700,
                  size: 14,
                  color: kLightGreyTextColor,
                ),
                SizedBox(height: 25),
                _amountOwed,
                SizedBox(height: 10),
                _paymentDetails,
                SizedBox(height: 10),
                _amountPaid,
                SizedBox(height: 10),
                _totalInvoicedAmount,
                Spacer(),
                AppButton.elevated(
                  text: "Pay Invoice",
                  onTap: _showMakePaymentSheet,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0, bottom: 15.0),
                  child: AppButton.outlined(
                    text: "View Payment History",
                    onTap: () => (),
                  ),
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  _showMakePaymentSheet() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return MAkeInvoicePaymentSheet();
      },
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

  Widget get _amountOwed {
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
            "Amount Owed",
            weight: FontWeight.w400,
            size: 13,
            color: kLightGreyTextColor,
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              HeadingText("N500.00"),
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
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                "Description",
                weight: FontWeight.w500,
                size: 13,
                color: kDarkGreyTextColor,
              ),
              AppText(
                "Payment for Estate security",
                weight: FontWeight.w600,
                size: 15,
              ),
            ],
          ),
          Divider(thickness: 0.5, color: kBorderColor),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                "Date Issued",
                weight: FontWeight.w500,
                size: 13,
                color: kDarkGreyTextColor,
              ),
              AppText(
                "January 1st, 2024",
                weight: FontWeight.w600,
                size: 15,
              ),
            ],
          ),
          Divider(thickness: 0.5, color: kBorderColor),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                "Due date",
                weight: FontWeight.w500,
                size: 13,
                color: kDarkGreyTextColor,
              ),
              AppText(
                "January 30th, 2024",
                weight: FontWeight.w600,
                size: 15,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget get _amountPaid {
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
            "Amount Paid",
            weight: FontWeight.w400,
            size: 13,
            color: kLightGreyTextColor,
          ),
          AppText(
            "N0.00",
            weight: FontWeight.w600,
            size: 15,
          ),
        ],
      ),
    );
  }

  Widget get _totalInvoicedAmount {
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
              "Total Invoiced Amount",
              weight: FontWeight.w400,
              color: kLightGreyTextColor,
              size: 13,
            ),
            AppText(
              "N500.00",
              weight: FontWeight.w600,
              size: 15,
            ),
          ],
        ),
      ),
    );
  }
}
