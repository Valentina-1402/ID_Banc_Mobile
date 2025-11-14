// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/due/residence_due_invoice.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/paid/residence_paid_invoice.dart';

class ResidenceInvoiceScreen extends StatefulWidget {
  const ResidenceInvoiceScreen({super.key});

  static const route = 'residence_invoice_screen';

  @override
  State<ResidenceInvoiceScreen> createState() => _ResidenceInvoiceScreenState();
}

class _ResidenceInvoiceScreenState extends State<ResidenceInvoiceScreen>
    with SingleTickerProviderStateMixin {
  int currentTab = 0;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  final List<Widget> _tabs = [
    ResidenceDueInvoice(),
    ResidencePaidInvoice(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "My Bills",
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 44,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: kTabContainerColor,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: TabBar.secondary(
                indicator: BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadius.circular(20),
                ),
                dividerColor: Colors.transparent,
                unselectedLabelColor: kLightGreyTextColor,
                controller: _tabController,
                // labelColor: LittleColors.black,
                tabs: [
                  Tab(
                      child: AppText(
                    "Due Invoices",
                    size: 14,
                    weight: FontWeight.w600,
                  )),
                  Tab(
                      child: AppText(
                    "Paid Invoices",
                    size: 14,
                    weight: FontWeight.w600,
                  )),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: _tabs,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
