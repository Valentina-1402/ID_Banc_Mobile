// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/widgets/tab_button.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/cancel_card_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/card_pin_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/debit_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/spending_limit_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/recent_customer_card_transaction_widget.dart';

class CustomerNfcCardScreen extends StatefulWidget {
  const CustomerNfcCardScreen({super.key});

  static const route = 'customer_nfc_card_screen';

  @override
  State<CustomerNfcCardScreen> createState() => _CustomerNfcCardScreenState();
}

class _CustomerNfcCardScreenState extends State<CustomerNfcCardScreen> {
  int? _selectedValue;
  bool _idSelected = false;

  bool isMenuOpen = false;

  final List<RecentCustomerCardTransactionModel> recentItems = [
    RecentCustomerCardTransactionModel(
      title: "Groceries",
      subtitle: "Today",
      amount: "N500",
      onTap: () {},
    ),
    RecentCustomerCardTransactionModel(
      title: "Light Bills",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentCustomerCardTransactionModel(
      title: "Figma Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentCustomerCardTransactionModel(
      title: "Data Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentCustomerCardTransactionModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "NFC Card",
      ),
      backgroundColor: kWhite,
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomerNfcCardWidget(balance: "", idName: "", date: "date"),
                SizedBox(height: 30),
                Row(
                  children: [
                    Flexible(
                      child: SizedBox(
                        height: 40,
                        child: TabButton(
                          onTap: _showCardDetails,
                          icon: Icon(CupertinoIcons.eye_fill,
                              size: 14, color: kIconColor),
                          text: "View Card",
                          weight: FontWeight.w700,
                          buttonType: ButtonType.outline,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Flexible(
                      // flex: 1,
                      child: SizedBox(
                        height: 40,
                        child: TabButton(
                          onTap: () {},
                          text: "Freeze Card",
                          icon: SvgPicture.asset(SvgAssets.snow),
                          weight: FontWeight.w700,
                          buttonType: ButtonType.outline,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Flexible(
                      flex: 0,
                      child: SizedBox(
                          height: 40,
                          child: PopupMenuButton<int>(
                            constraints:
                                BoxConstraints(minWidth: 187, minHeight: 130),
                            offset: Offset(-10, 40),
                            color: kWhite,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(color: kBorderColor, width: 0.5),
                            ),
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                value: 1,
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      SvgAssets.keyIcon,
                                    ),
                                    SizedBox(width: 10),
                                    AppText(
                                      "View Card Pin",
                                      size: 14,
                                      weight: FontWeight.w600,
                                      color: _selectedValue == 1
                                          ? kVerificationColor
                                          : kContrastColor,
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuDivider(),
                              PopupMenuItem(
                                value: 2,
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      SvgAssets.limitIcon,
                                    ),
                                    SizedBox(width: 10),
                                    AppText(
                                      "Limit Card",
                                      size: 14,
                                      weight: FontWeight.w600,
                                    ),
                                    SizedBox(width: 70),
                                  ],
                                ),
                              ),
                              PopupMenuDivider(),
                              PopupMenuItem(
                                value: 3,
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      SvgAssets.cancelIcon,
                                    ),
                                    SizedBox(width: 10),
                                    AppText(
                                      "Cancel Card",
                                      size: 14,
                                      weight: FontWeight.w600,
                                    ),
                                    SizedBox(width: 70),
                                  ],
                                ),
                              ),
                            ],
                            onOpened: () {
                              setState(() => isMenuOpen = true);
                            },
                            onCanceled: () {
                              setState(() => isMenuOpen = false);
                            },
                            onSelected: (value) {
                              setState(() => isMenuOpen = false);
                              switch (value) {
                                case 1:
                                  _showCardPinDetails();
                                  break;
                                case 2:
                                  _showLimitCard();
                                  break;
                                case 3:
                                  _showCancelCard();
                                  break;
                                default:
                                  break;
                              }
                            },
                            icon: Row(
                              children: [
                                AppText("More",
                                    weight: FontWeight.w700, size: 13),
                                SizedBox(width: 5),
                                Icon(
                                  isMenuOpen
                                      ? CupertinoIcons.chevron_up
                                      : CupertinoIcons.chevron_down,
                                  size: 14,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          )),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                // _customerCardActivityEmpty
                _recentCustomerCardTrasanctionsFilled
              ],
            ),
            // SizedBox(height: 44),
          ],
        ),
      ),
    );
  }

  Widget get _recentCustomerCardTrasanctionsFilled {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Card Activity",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        // RecentCustomerCardTransactionWidget(items: recentItems),
      ],
    );
  }

  _showCardPinDetails() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return CardPinDetailsSheet();
      },
    );
  }

  _showLimitCard() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return SpendingLimiScreen();
      },
    );
  }

  _showCancelCard() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return CancelCardSheet();
      },
    );
  }

  _showCardDetails() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return CardDetailsSheet();
      },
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

Widget get _customerCardActivityEmpty {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AppText(
        "Card Activity",
        weight: FontWeight.w700,
        size: 14,
        color: kLightGreyTextColor,
      ),
      SizedBox(height: 15),
      Container(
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
              "No Activity Yet",
              size: 15,
              weight: FontWeight.w700,
              color: kContrastColor,
            ),
            SizedBox(height: 2),
            AppText(
              "When you use this card we will display the details here",
              size: 13,
              color: kLightGreyColor,
            ),
          ],
        ),
      ),
    ],
  );
}

class CustomerNfcCardWidget extends StatelessWidget {
  const CustomerNfcCardWidget(
      {super.key,
      required this.balance,
      required this.idName,
      required this.date});

  final String balance;
  final String idName;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 236,
      width: 350,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20), color: kContrastColor),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 32, horizontal: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(SvgAssets.wifiIcon),
                SizedBox(height: 40),
                AppText("6037 9975",
                    weight: FontWeight.w700, size: 18.01, color: kWhite),
                AppText("9598 3090",
                    weight: FontWeight.w700, size: 18.01, color: kWhite),
                Spacer(),
                Row(
                  children: [
                    AppText("Exp",
                        weight: FontWeight.w400, size: 13.5, color: kWhite),
                    SizedBox(width: 5),
                    AppText("09/24",
                        weight: FontWeight.w700, size: 13.51, color: kWhite)
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 10,
            right: 20,
            child: Stack(
              children: [
                SvgPicture.asset(SvgAssets.rainbow),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
