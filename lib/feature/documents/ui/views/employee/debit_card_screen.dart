// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/cancel_card_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/card_pin_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/spending_limit_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/transaction_history_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/recent_transaction_widget.dart';

class DebitCardScreen extends StatefulWidget {
  const DebitCardScreen({super.key});

  static const route = 'debit_card_screen';

  @override
  State<DebitCardScreen> createState() => _DebitCardScreenState();
}

class _DebitCardScreenState extends State<DebitCardScreen> {
  final List<RecentTransactionModel> recentItems = [
    RecentTransactionModel(
      title: "Groceries",
      subtitle: "Today",
      amount: "N500",
      onTap: () {},
    ),
    RecentTransactionModel(
      title: "Light Bills",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentTransactionModel(
      title: "Figma Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentTransactionModel(
      title: "Data Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentTransactionModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
  ];

  int? _selectedValue;
  bool _idSelected = false;

  bool isMenuOpen = false;

  bool isCardFrozen = false;

  void toggleCardFreeze() {
    setState(() {
      isCardFrozen = !isCardFrozen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(hasLeading: true, title: "Debit Card"),
      backgroundColor: kWhite,
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                HeadingText("N4,520.00", size: 32),
                SizedBox(height: 5),
                AppText("Total wallet balance",
                    size: 14,
                    weight: FontWeight.w500,
                    color: kDarkGreyTextColor),
              ],
            ),
            SizedBox(height: 44),
            DebitCardWidget(
              balance: "",
              idName: "",
              date: "",
              isCardFrozen: isCardFrozen,
            ),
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
                      onTap: toggleCardFreeze,
                      text: isCardFrozen ? "Unfreeze Card" : "Freeze Card",
                      icon: isCardFrozen
                          ? SvgPicture.asset(SvgAssets.unfreeze)
                          : SvgPicture.asset(SvgAssets.snow),
                      weight: FontWeight.w700,
                      buttonType: ButtonType.outline,
                      fontSize: 13,
                    ),
                  ),
                ),
                SizedBox(width: 5),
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
                            side: BorderSide(color: kBorderColor, width: 0.5)),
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
                            AppText("More", weight: FontWeight.w700, size: 13),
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
            // _cardActivityEmpty
            _recentCardTrasanctionsFilled
          ],
        ),
      ),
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

  Widget get _cardActivityEmpty {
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
          height: 86,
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
                "No Transactions Yet",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              SizedBox(height: 2),
              AppText(
                "When you spend we will display the details here",
                size: 13,
                color: kLightGreyColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget get _recentCardTrasanctionsFilled {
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
        RecentTransactioonWidget(items: recentItems),
      ],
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

class DebitCardWidget extends StatefulWidget {
  const DebitCardWidget(
      {Key? key,
      required this.balance,
      required this.idName,
      required this.isCardFrozen,
      required this.date})
      : super(key: key);

  final String balance;
  final String idName;
  final String date;
  final bool isCardFrozen;

  @override
  State<DebitCardWidget> createState() => _DebitCardWidgetState();
}

class _DebitCardWidgetState extends State<DebitCardWidget> {
  Widget get overlayDialog {
    return Positioned.fill(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 166,
                  height: 48,
                  padding: const EdgeInsets.all(10),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    shadows: [
                      BoxShadow(
                        color: Color(0x3F515151),
                        blurRadius: 40,
                        offset: Offset(0, 0),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(SvgAssets.snow),
                      SizedBox(width: 5),
                      AppText(
                        "Card is Frozen",
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 236,
          width: 350,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20), color: kContrastColor),
          child: Stack(
            children: [
              Positioned(
                top: 0,
                right: 0,
                child: Stack(
                  children: [
                    SvgPicture.asset(SvgAssets.visaCard),
                    Positioned(
                      child: Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SvgPicture.asset(SvgAssets.wifiIcon),
                            SizedBox(width: 220),
                            SvgPicture.asset(SvgAssets.visa),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 0,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          AppText("6037 9975",
                              weight: FontWeight.w700,
                              size: 18.01,
                              color: kWhite),
                          AppText("9598 3090",
                              weight: FontWeight.w700,
                              size: 18.01,
                              color: kWhite)
                        ],
                      ),
                      SizedBox(width: 160),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText("Exp",
                              weight: FontWeight.w400,
                              size: 13.5,
                              color: kWhite),
                          AppText("09/24",
                              weight: FontWeight.w700,
                              size: 18.01,
                              color: kWhite)
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (widget.isCardFrozen) overlayDialog,
            ],
          ),
        ),
      ],
    );
  }
}

class CardDetailsSheet extends StatelessWidget {
  const CardDetailsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: MediaQuery.of(context).size.height * 0.5,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => app<AppNavigator>().pop(),
                  padding: EdgeInsets.zero,
                  icon: Icon(CupertinoIcons.chevron_down,
                      size: 22, color: kDarkGreyColor),
                ),
                AppText("View Card Details", size: 16, weight: FontWeight.w600),
                SizedBox(width: 20),
              ],
            ),
            SizedBox(height: 40),
            TileItem(
              title: "Cardholder name",
              subtitle: "HENRY NNALUE",
            ),
            SizedBox(height: 20),
            TileItem(
              title: "Expiry Date",
              subtitle: "08/27",
            ),
            SizedBox(height: 20),
            TileItem(
              title: "Card number",
              subtitle: "0123 4567 8965 4123",
            ),
            SizedBox(height: 20),
            TileItem(
              title: "Security Code (CVV)",
              subtitle: "021",
            ),
          ],
        ));
  }
}

class TileItem extends StatelessWidget {
  const TileItem({
    super.key,
    required this.title,
    this.subtitle,
    this.buttonText,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final String? buttonText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  title,
                  size: 15,
                  weight: FontWeight.w500,
                  color: kLightGreyColor,
                ),
                SizedBox(height: 2),
                if (subtitle != null)
                  AppText(
                    "$subtitle",
                    size: 16,
                    weight: FontWeight.w500,
                    color: kContrastColor,
                  ),
              ],
            ),
          ),
          CopyButton(title: "Copy", onTap: onTap),
        ],
      ),
    );
  }
}
