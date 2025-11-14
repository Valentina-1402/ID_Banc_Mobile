// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/widgets/tab_button.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/debit_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/nfc/nfc_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/employee_card_types.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/recent_transaction_widget.dart';

class EmployeeIdInfoScreen extends StatefulWidget {
  const EmployeeIdInfoScreen({super.key});

  static const route = 'employee_id_info_screen';

  @override
  State<EmployeeIdInfoScreen> createState() => _EmployeeIdInfoScreenState();
}

class _EmployeeIdInfoScreenState extends State<EmployeeIdInfoScreen> {
  final List<EmployeeCardModel> items = [
    EmployeeCardModel(
      title: "Oluwafemi Fashikun",
      subtitle: "Debit Card",
      imgAsset: ImageAssets.debitCard,
      onTap: () {
        app<AppNavigator>().pushNamed(DebitCardScreen.route);
      },
    ),
    EmployeeCardModel(
      title: "Oluwafemi Fashikun",
      subtitle: "NFC Card",
      imgAsset: ImageAssets.nfcCardSmall,
      onTap: () {
        app<AppNavigator>().pushNamed(NfcCardScreen.route);
      },
    ),
  ];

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Employee ID",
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
                EmployeeIdCardWidget(
                  balance: "N0.00",
                  idName: "Schoolable",
                  date: "20/12/23",
                ),
                SizedBox(height: 20),
                // AppButton.outlined(
                //   text: "Withdraw Salary",
                //   icon: SvgPicture.asset(SvgAssets.wuthdrawIcon),
                //   onTap: () {},
                // ),
                Button(
                  title: "Withdraw Salary",
                  asset: SvgAssets.wuthdrawIcon,
                  onTap: () {},
                ),
                SizedBox(height: 20),
                // _employeeCardEmpty,
                // SizedBox(height: 30),
                // _recentTrasanctionsEmpty,
                _emplyeeCardFilled,
                SizedBox(height: 30),
                _recentTrasanctionsFilled
              ],
            ),
            SizedBox(height: 44),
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

  Widget get _emplyeeCardFilled {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Employee Card",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        EmployeeCardTypes(items: items),
      ],
    );
  }

  Widget get _employeeCardEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Employee Card",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        Container(
          height: 140,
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
                "No Card yet",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              SizedBox(height: 2),
              AppText(
                "Request for a card to enjoy all benefits",
                size: 13,
                color: kLightGreyColor,
              ),
              SizedBox(height: 17),
              SizedBox(
                width: 180,
                child: TabButton(
                  onTap: () {},
                  height: 34,
                  text: "Request Employee Card",
                  icon: SvgPicture.asset(SvgAssets.plusWhite),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget get _recentTrasanctionsEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Recent Transactions",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        Container(
          height: 86,
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(24, 20, 12, 16),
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

  Widget get _recentTrasanctionsFilled {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Recent Transactions",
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

class EmployeeIdCardWidget extends StatelessWidget {
  const EmployeeIdCardWidget(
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
      height: 182,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20), color: kContrastColor),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15),
                AppText(
                  "Salary Balance",
                  weight: FontWeight.w500,
                  size: 14,
                  color: kDimGreyTextColor,
                ),
                // SizedBox(height: 10),
                AppText(
                  balance,
                  weight: FontWeight.w700,
                  size: 24,
                  color: kDimGreyTextColor,
                ),
                Spacer(),
                GradientDivider(),
                SizedBox(height: 10),
                AppText("ID Issued by ${idName}",
                    size: 12, weight: FontWeight.w500, color: kIdNameColor),
                // SizedBox(height: 2),
                AppText("Added on ${date}",
                    size: 12, weight: FontWeight.w500, color: kIdNameColor),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: SvgPicture.asset(
              SvgAssets.employeeCardIcon,
              color: kWhite,
            ),
          ),
        ],
      ),
    );
  }
}

class GradientDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color.fromRGBO(255, 255, 255, 0.28),
            Color.fromRGBO(255, 255, 255, 0),
          ],
        ),
      ),
    );
  }
}
