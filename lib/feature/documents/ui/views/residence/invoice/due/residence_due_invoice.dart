import 'package:flutter/cupertino.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/due/security_levy_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/due_invoice_widget.dart';

class ResidenceDueInvoice extends StatefulWidget {
  const ResidenceDueInvoice({super.key});

  @override
  State<ResidenceDueInvoice> createState() => _ResidenceDueInvoiceState();
}

class _ResidenceDueInvoiceState extends State<ResidenceDueInvoice> {
  final List<DueInvoiceModel> recentItems = [
    DueInvoiceModel(
      title: "Security Levy",
      amount: "N500",
      onTap: () {
        app<AppNavigator>().pushNamed(SecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Estate Maintenance",
      amount: "N20,000",
      onTap: () {
        app<AppNavigator>().pushNamed(SecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Water Bill",
      amount: "N87,000",
      onTap: () {
        app<AppNavigator>().pushNamed(SecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Security Levy",
      amount: "N500",
      onTap: () {
        app<AppNavigator>().pushNamed(SecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Estate Maintenance",
      amount: "N20,000",
      onTap: () {
        app<AppNavigator>().pushNamed(SecurityLevyScreen.route);
      },
    ),
    DueInvoiceModel(
      title: "Water Bill",
      amount: "N87,000",
      onTap: () {
        app<AppNavigator>().pushNamed(SecurityLevyScreen.route);
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 35),
          // _dueInvoiceEmpty,
          DueInvoiceWidget(items: recentItems, date: "January, 2024"),
          SizedBox(height: 40),
          DueInvoiceWidget(items: recentItems, date: "December, 2024"),
        ],
      ),
    );
  }

  Widget get _dueInvoiceEmpty {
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
          Image.asset(ImageAssets.dueInvoice, height: 97, width: 88),
          SizedBox(height: 30),
          HeadingText("You have no Invoices due", size: 16),
          SizedBox(height: 10),
          AppText(
            "When your estate sends you a bill, you’ll see them here",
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
