// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:ui';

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
import 'package:id_banc_mobile/feature/documents/ui/views/employee/nfc/recent_card_activity_widget.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/spending_limit_sheet.dart';

class NfcCardScreen extends StatefulWidget {
  const NfcCardScreen({super.key});

  static const route = 'nfc_card_screen';

  @override
  State<NfcCardScreen> createState() => _NfcCardScreenState();
}

class _NfcCardScreenState extends State<NfcCardScreen> {
  int? _selectedValue;
  bool _idSelected = false;

  bool isMenuOpen = false;

  final List<RecentCardActivityModel> recentItems = [
    RecentCardActivityModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    RecentCardActivityModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    RecentCardActivityModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    RecentCardActivityModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    RecentCardActivityModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
  ];

  bool isCardFrozen = false;

  void toggleCardFreeze() {
    setState(() => isCardFrozen = !isCardFrozen);
  }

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
                NfcCardWidget(
                  balance: "",
                  idName: "",
                  date: "date",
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
                // _cardActivityEmpty
                _recentCardTrasanctionsFilled
              ],
            ),
            // SizedBox(height: 44),
          ],
        ),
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
        RecentCardActivityWidget(items: recentItems),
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

class NfcCardWidget extends StatefulWidget {
  const NfcCardWidget(
      {super.key,
      required this.balance,
      required this.idName,
      required this.isCardFrozen,
      required this.date});

  final String balance;
  final String idName;
  final String date;
  final bool isCardFrozen;

  @override
  State<NfcCardWidget> createState() => _NfcCardWidgetState();
}

class _NfcCardWidgetState extends State<NfcCardWidget> {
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
        Image.asset(ImageAssets.nfcCard),
        Positioned(
          top: 0,
          left: 0,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText("Oluwafemi Fashikun",
                    weight: FontWeight.w700, size: 18, color: kWhite),
                AppText("NFC Card",
                    weight: FontWeight.w400, size: 14, color: kWhite)
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 20),
            child: SvgPicture.asset(SvgAssets.nfcWifi),
          ),
        ),
        if (widget.isCardFrozen) overlayDialog,
      ],
    );
  }
}
