import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/residence/residence_id_information_screen.dart';

class ResidenceIdDetailsScreen extends StatefulWidget {
  const ResidenceIdDetailsScreen({super.key});

  @override
  State<ResidenceIdDetailsScreen> createState() =>
      _ResidenceIdDetailsScreenState();
}

class _ResidenceIdDetailsScreenState extends State<ResidenceIdDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.all(20),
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
                IconButton(
                  onPressed: () => app<AppNavigator>().pop(),
                  padding: EdgeInsets.zero,
                  icon: Icon(CupertinoIcons.chevron_down,
                      size: 22, color: kDarkGreyColor),
                ),
                SizedBox(height: 20),
                CircularShadwowContainer(
                  asset: ImageAssets.mapleHouseLogo,
                  assetSize: 32,
                  size: 64,
                ),
                SizedBox(height: 20),
                HeadingText(
                  "Maple Wood Estate",
                  size: 22,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 5),
                AppText(
                  "Benefits you’ll derive from being a registered resident of Lagos state",
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                SizedBox(height: 40),
                ResidenceInfoWidget(
                    customerInfo:
                        "Sed et adipiscing velit pellentesque euismod sed sit in. Ante enim vel."),
                SizedBox(height: 10),
                ResidenceInfoWidget(
                    customerInfo:
                        "Euismod cursus nisl scelerisque suspendisse purus in mauris. Mauris."),
                SizedBox(height: 10),
                ResidenceInfoWidget(
                    customerInfo:
                        "Cras mattis duis pulvinar elementum fringilla. Vestibulum diam sed eget."),
                SizedBox(height: 10),
                ResidenceInfoWidget(
                    customerInfo:
                        "Sed ac turpis mi gravida at malesuada. Amet pellentesque odio est interdum."),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: AppButton.elevated(
                    text: "Continue",
                    onTap: _showResidenceDetaiilsInfo,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  _showResidenceDetaiilsInfo() {
    app<AppNavigator>().pop();
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return ResidenceInfoDetailsSheet();
      },
    );
  }
}

class ResidenceInfoDetailsSheet extends StatefulWidget {
  const ResidenceInfoDetailsSheet({super.key});

  @override
  State<ResidenceInfoDetailsSheet> createState() =>
      _ResidenceInfoDetailsSheetState();
}

class _ResidenceInfoDetailsSheetState extends State<ResidenceInfoDetailsSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.all(20),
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
                IconButton(
                  onPressed: () => app<AppNavigator>().pop(),
                  padding: EdgeInsets.zero,
                  icon: Icon(CupertinoIcons.chevron_down,
                      size: 22, color: kDarkGreyColor),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    CircularContainer(
                      asset: SvgAssets.idBanc,
                      assetColor: kWhite,
                      assetSize: 20,
                      color: kCircleColor,
                      size: 48,
                    ),
                    SvgPicture.asset(SvgAssets.plusDark),
                    SizedBox(width: 20),
                    CircularShadwowContainer(
                      asset: ImageAssets.mapleHouseLogo,
                      assetSize: 20,
                      size: 48,
                    ),
                  ],
                ),
                SizedBox(height: 30),
                AppText(
                  "You are about to share this information with the Lagos State Government",
                  size: 22,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 10),
                AppText(
                  "Here are the information we will be providing to Lagos State Government:",
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                SizedBox(height: 20),
                AppText(
                  "Full Name",
                  size: 15,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                // SizedBox(height: 10),
                AppText(
                  "Oluwafemi fashikun",
                  weight: FontWeight.w500,
                  size: 15,
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                SizedBox(height: 10),
                Divider(thickness: 0.5),
                SizedBox(height: 10),
                AppText(
                  "Bank Verification Number",
                  size: 15,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                // SizedBox(height: 10),
                AppText(
                  "0123456****",
                  weight: FontWeight.w500,
                  size: 15,
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                SizedBox(height: 10),
                Divider(thickness: 0.5),
                SizedBox(height: 10),
                AppText(
                  "National Identity Number (NIN)",
                  size: 15,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                // SizedBox(height: 10),
                AppText(
                  "0123456****",
                  weight: FontWeight.w500,
                  size: 15,
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                SizedBox(height: 10),
                Divider(thickness: 0.5),
                SizedBox(height: 10),
                AppText(
                  "International Passport",
                  size: 15,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                // SizedBox(height: 10),
                AppText(
                  "A05638****",
                  weight: FontWeight.w500,
                  size: 15,
                  color: kDarkGreyTextColor,
                  // height: 1.5,
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20.0),
                  child: Row(
                    children: [
                      Flexible(
                        child: AppButton.outlined(
                          text: "Cancel",
                          onTap: () {
                            // app<AppNavigator>()
                            //     .pushNamed(AccountVerifyPhoneScreen.route);
                          },
                        ),
                      ),
                      Flexible(
                        flex: 2,
                        child: AppButton.elevated(
                          text: "Approve Connection",
                          onTap: _showResidenceIdApproved,
                        ),
                      ),
                      // Spacer(flex: 2),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  _showResidenceIdApproved() {
    app<AppNavigator>().pop();
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return ResidenceIdApproved();
      },
    );
  }
}

class ResidenceIdApproved extends StatefulWidget {
  const ResidenceIdApproved({super.key});

  @override
  State<ResidenceIdApproved> createState() => _ResidenceIdApprovedState();
}

class _ResidenceIdApprovedState extends State<ResidenceIdApproved> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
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
          IconButton(
            onPressed: () => app<AppNavigator>().pop(),
            padding: EdgeInsets.zero,
            icon: Icon(CupertinoIcons.chevron_down,
                size: 22, color: kDarkGreyColor),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // SizedBox(height: 20),
                Spacer(),
                CircularContainer(
                  asset: SvgAssets.check,
                  assetSize: 20,
                  color: kCircleColor,
                  size: 64,
                ),
                SizedBox(height: 30),
                HeadingText("Residency ID created"),
                Padding(
                  padding: EdgeInsets.only(top: 5),
                  child: AppText(
                    "We have sucessfully added Lagos State to the list of your residency ID.",
                    color: kDarkGreyTextColor,
                    align: TextAlign.center,
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Column(
                    children: [
                      AppButton.elevated(
                        text: "Done",
                        onTap: () {
                          app<AppNavigator>().pop();
                        },
                      ),
                      AppButton.outlined(
                        text: "View ID Information",
                        onTap: () {
                          app<AppNavigator>().pop();
                          app<AppNavigator>()
                              .pushNamed(ResidenceIdInformationScreen.route);
                        },
                      ),
                      // Spacer(flex: 2),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ResidenceInfoWidget extends StatelessWidget {
  const ResidenceInfoWidget({super.key, required this.customerInfo});

  final String customerInfo;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircularContainer(
          asset: SvgAssets.check,
          assetSize: 6,
          color: kCircleColorBg,
          size: 17,
        ),
        Expanded(
          child: AppText(
            customerInfo,
            color: kDarkGreyTextColor,
          ),
        )
      ],
    );
  }
}
