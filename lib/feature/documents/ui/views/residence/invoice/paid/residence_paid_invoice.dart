// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/due_invoice_widget.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/paid/paid_security_levy_screen.dart';

class ResidencePaidInvoice extends StatefulWidget {
  const ResidencePaidInvoice({super.key});

  @override
  State<ResidencePaidInvoice> createState() => _ResidencePaidInvoiceState();
}

class _ResidencePaidInvoiceState extends State<ResidencePaidInvoice> {
  final List<DueInvoiceModel> recentItems = [
    DueInvoiceModel(
      title: "Security Levy",
      amount: "N500",
      onTap: () {
        app<AppNavigator>().pushNamed(PaidSecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Estate Maintenance",
      amount: "N20,000",
      onTap: () {
        app<AppNavigator>().pushNamed(PaidSecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Water Bill",
      amount: "N87,000",
      onTap: () {
        app<AppNavigator>().pushNamed(PaidSecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Security Levy",
      amount: "N500",
      onTap: () {
        app<AppNavigator>().pushNamed(PaidSecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Estate Maintenance",
      amount: "N20,000",
      onTap: () {
        app<AppNavigator>().pushNamed(PaidSecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Water Bill",
      amount: "N87,000",
      onTap: () {
        app<AppNavigator>().pushNamed(PaidSecurityLevyScreen.route);
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 35),
        // _paidInvoiceEmpty,
        DueInvoiceWidget(items: recentItems, date: "January, 2024"),
      ],
    );
  }

  Widget get _paidInvoiceEmpty {
    return Container(
      height: 417,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(ImageAssets.paidInvoice, height: 97, width: 88),
          SizedBox(height: 30),
          HeadingText("Nothing to see here", size: 16),
          SizedBox(height: 10),
          AppText(
            "When you pay an invoice, they’ll appear here for you to keep track of your payments",
            align: TextAlign.center,
            size: 14,
            color: kLightGreyTextColor,
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  List<BoxShadow> get _shadow {
    return [
      BoxShadow(
        color: kContainerShadowColor,
        blurRadius: 16.0,
        offset: Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }
}
