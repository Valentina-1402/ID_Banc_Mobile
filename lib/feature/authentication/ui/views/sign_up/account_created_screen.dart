// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';

class AccountCreatedScreen extends StatelessWidget {
  const AccountCreatedScreen({super.key});

  static const route = 'account_created_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: CustomAppBar(),
      backgroundColor: kWhite,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.end,
              //   children: [
              //     InkWell(
              //       onTap: () {
              //         app<AppNavigator>()
              //             .pushNamedAndRemoveUntil(DashboardHome.route);
              //       },
              //       child: AppText(
              //         "Skip",
              //         weight: FontWeight.w700,
              //         color: kDarkGreyTextColor,
              //       ),
              //     )
              //   ],
              // ),
              Spacer(),
              CircularContainer(
                asset: SvgAssets.check,
                assetSize: 20,
                color: kCircleColor,
                size: 64,
              ),
              SizedBox(height: 30),
              HeadingText("Account Created!"),
              Padding(
                padding: EdgeInsets.only(top: 5),
                child: AppText(
                  "Your ID Banc account has been created successfully. Please proceed to your dashboard to access your account.",
                  color: kDarkGreyTextColor,
                  align: TextAlign.center,
                ),
              ),
              Spacer(),
              AppButton.elevated(
                text: "Proceed To Dashboard",
                onTap: () {
                  app<AppPreferences>().hasBoarded = true;
                  // app<AppNavigator>()
                  //     .pushNamed(AccountVerificationInfoScreen.route);
                  app<AppNavigator>()
                      .pushNamedAndRemoveUntil(DashboardHome.route);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
