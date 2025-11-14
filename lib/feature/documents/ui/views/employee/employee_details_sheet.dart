// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/employee_id_information_screen.dart';

class EmployeeDetailsScreen extends StatefulWidget {
  const EmployeeDetailsScreen({super.key});

  @override
  State<EmployeeDetailsScreen> createState() => _EmployeeDetailsScreenState();
}

class _EmployeeDetailsScreenState extends State<EmployeeDetailsScreen> {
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
                      asset: ImageAssets.schoolableLogo,
                      assetSize: 20,
                      size: 48,
                    ),
                  ],
                ),
                SizedBox(height: 30),
                AppText(
                  "You are about to connect to Schoolable Employee ID",
                  size: 22,
                  weight: FontWeight.w700,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 10),
                AppText(
                  "Here are the information we will be providing to Schoolable:",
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
                            onTap: _showEmployeeIdDetails),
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

  _showEmployeeIdDetails() {
    app<AppNavigator>().pop();
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return EmployeeIdApproved();
      },
    );
  }
}

class EmployeeIdApproved extends StatefulWidget {
  const EmployeeIdApproved({super.key});

  @override
  State<EmployeeIdApproved> createState() => _EmployeeIdApprovedState();
}

class _EmployeeIdApprovedState extends State<EmployeeIdApproved> {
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
                HeadingText("Employee ID added"),
                Padding(
                  padding: EdgeInsets.only(top: 5),
                  child: AppText(
                    "We have sucessfully added Schoolable to the list of your Employee ID.",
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
                              .pushNamed(EmployeeIdInfoScreen.route);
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
