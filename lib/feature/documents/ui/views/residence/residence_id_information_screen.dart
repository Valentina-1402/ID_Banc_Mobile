import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/core/widgets/tab_button.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer__id_details_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_debit_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/nfc/customer_nfc_card_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/invoice/residence_invoice_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/recent_activity_card_activity_widget.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/customer_card_types.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/recent_customer_card_transaction_widget.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/recent_residence_card_transaction_widget.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/residence_card_types.dart';

class ResidenceIdInformationScreen extends StatefulWidget {
  const ResidenceIdInformationScreen({super.key});

  static const route = 'residence_id_information_screen';

  @override
  State<ResidenceIdInformationScreen> createState() =>
      _ResidenceIdInformationScreenState();
}

class _ResidenceIdInformationScreenState
    extends State<ResidenceIdInformationScreen> {
  final List<ResidenceCardModel> items = [
    ResidenceCardModel(
      title: "Oluwafemi Fashikun",
      subtitle: "Debit Card",
      imgAsset: ImageAssets.customerDebitCard,
      onTap: () {
        // app<AppNavigator>().pushNamed(CustomerDebitCardScreen.route);
      },
    ),
    ResidenceCardModel(
      title: "Oluwafemi Fashikun",
      subtitle: "NFC Card",
      imgAsset: ImageAssets.customerNfcCard,
      onTap: () {
        // app<AppNavigator>().pushNamed(CustomerNfcCardScreen.route);
      },
    ),
  ];

  final List<RecentResidenceCardTransactionModel> recentItems = [
    RecentResidenceCardTransactionModel(
      title: "Groceries",
      subtitle: "Today",
      amount: "N500",
      onTap: () {},
    ),
    RecentResidenceCardTransactionModel(
      title: "Light Bills",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentResidenceCardTransactionModel(
      title: "Figma Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentResidenceCardTransactionModel(
      title: "Data Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    RecentResidenceCardTransactionModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
  ];

  final List<RecentResidenceCardActiivtyModel> recentActivityItems = [
    RecentResidenceCardActiivtyModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    RecentResidenceCardActiivtyModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    RecentResidenceCardActiivtyModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    RecentResidenceCardActiivtyModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    RecentResidenceCardActiivtyModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Customer ID",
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
                ResidenceCardWidget(
                  balance: "N0.00",
                  idName: "Maple Wood Estate",
                  date: "20/12/23",
                ),
                SizedBox(height: 20),
                Button(
                  title: "Withdraw Funds",
                  asset: SvgAssets.wuthdrawIcon,
                  onTap: () {},
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ButtonColumn(
                        title: "Invoices",
                        asset: SvgAssets.invoiceIcon,
                        onTap: () => app<AppNavigator>()
                            .pushNamed(ResidenceInvoiceScreen.route),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ButtonColumn(
                        title: "Check In/Out",
                        asset: SvgAssets.checkInIcon,
                        onTap: () {},
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ButtonColumn(
                        title: "QR Pay",
                        asset: SvgAssets.qrCodeIcon,
                        onTap: () {},
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: ButtonColumn(
                        title: "Visitor’s Code",
                        asset: SvgAssets.visitorIcon,
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                // _residenceCardEmpty,
                // SizedBox(height: 30),
                // _recentCardTrasanctionsEmpty,
                // SizedBox(height: 30),
                // _cardActivityEmpty,
                _residenceCardFilled,
                SizedBox(height: 30),
                _recentCardTrasanctionsFilled,
                SizedBox(height: 30),
                _recentCardActivityFilled,
              ],
            ),
            SizedBox(height: 44),
          ],
        ),
      ),
    );
  }

  Widget get _recentCardActivityFilled {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Check In/Out",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        RecentResidenceCardActivityWidget(items: recentActivityItems),
      ],
    );
  }

  Widget get _residenceCardFilled {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Residency Card",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        ResidenceCardTypes(items: items),
      ],
    );
  }

  Widget get _cardActivityEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Check In/Out",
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

  Widget get _residenceCardEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Residency Card",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 25),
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
                  text: "Request Resident Card",
                  icon: SvgPicture.asset(SvgAssets.plusWhite),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget get _recentCardTrasanctionsEmpty {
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

  Widget get _recentCardTrasanctionsFilled {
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
        ReccentResidenceCardTransactionWidget(items: recentItems),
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

class ResidenceCardWidget extends StatelessWidget {
  const ResidenceCardWidget(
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
          borderRadius: BorderRadius.circular(20), color: kIdCardColor3),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15),
                AppText(
                  "Wallet balance",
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
                    size: 12,
                    weight: FontWeight.w500,
                    color: kDimGreyTextColor),
                // SizedBox(height: 2),
                AppText("Added on ${date}",
                    size: 12,
                    weight: FontWeight.w500,
                    color: kDimGreyTextColor),
              ],
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: SvgPicture.asset(
              SvgAssets.residenceCardIcon,
              color: kWhite,
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonColumn extends StatelessWidget {
  const ButtonColumn({
    super.key,
    required this.title,
    this.buttonType = ButtonType.elevated,
    required this.asset,
    required this.onTap,
  });

  final String title;
  final String asset;
  final ButtonType buttonType;
  final VoidCallback onTap;

  bool get isOutline => buttonType == ButtonType.outline;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => {HapticFeedback.mediumImpact(), onTap()},
      child: Column(
        children: [
          Container(
            height: 56,
            width: 56,
            // margin: EdgeInsets.only(top: 12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              boxShadow: _shadow,
              color: kWhite,
              border: Border.all(color: kBorderColor, width: 1.0),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(child: SvgPicture.asset(asset)),
          ),
          SizedBox(height: 10),
          AppText(
            title,
            weight: FontWeight.w600,
            size: 12,
            color: kContrastColor,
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
