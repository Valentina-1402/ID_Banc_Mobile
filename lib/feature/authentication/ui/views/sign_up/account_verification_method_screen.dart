// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_bvn_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_nin_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/widgets/account_verification_select.dart';

class AccountVerificationScreen extends StatefulWidget {
  const AccountVerificationScreen({super.key});

  static const route = 'account_verification_method_screen';

  @override
  State<AccountVerificationScreen> createState() =>
      _AccountVerificationScreenState();
}

class _AccountVerificationScreenState extends State<AccountVerificationScreen> {
  VerificationOption? _verificationOption;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Verify your profile",
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Spacer(),
              AppText(
                "Please provide one of the following documents if you have one",
                size: 20,
                weight: FontWeight.w700,
                color: kContrastColor,
                align: TextAlign.start,
                // align: TextAlign.center,
              ),
              SizedBox(height: 15),
              AppText(
                "Documents issued by the Nigerian Government are the quickest for us to check. Make sure your document isn’t expired.",
                size: 15,
                weight: FontWeight.w400,
                color: kDarkGreyTextColor,
                align: TextAlign.start,
              ),
            ],
          ),
          // AccountVerificationSelect(onNextTapped: () {}),
          SizedBox(height: 40),
          Flexible(
            child: ListView.builder(
              padding: EdgeInsets.only(bottom: 16),
              itemCount: VerificationOption.values.length,
              itemBuilder: (context, index) {
                final option = VerificationOption.values[index];
                return GestureDetector(
                  onTap: () => {
                    HapticFeedback.lightImpact(),
                    setState(() => _verificationOption = option)
                  },
                  child: Container(
                    child: AbsorbPointer(
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(vertical: 8),
                        title: Row(
                          children: [
                            CircularContainer(
                              asset: option.asset,
                              assetSize: 16,
                              color: _verificationOption == null
                                  ? kCircleGreyColor
                                  : kCircleColor,
                              size: 40,
                            ),
                            AppText(option.string,
                                size: 15, weight: FontWeight.w600),
                          ],
                        ),
                        trailing: SizedBox(
                            height: 24,
                            width: 24,
                            child: Transform.scale(
                              scale: 1.4,
                              child: Radio<VerificationOption>(
                                groupValue: _verificationOption,
                                value: option,
                                activeColor: kVerificationColor,
                                onChanged: (value) =>
                                    setState(() => _verificationOption = value),
                              ),
                            )),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: AppButton.elevated(
              onTap: () {
                if (_verificationOption == VerificationOption.nin) {
                  _didTapNin();
                } else {
                  _didTapBvn();
                }
              },
              disabled: _verificationOption == null,
              text: "Continue",
            ),
          )
        ]),
      ),
    );
  }

  void _didTapBvn() {
    app<AppNavigator>().pushNamed(AccountBvnScreen.route);
  }

  void _didTapNin() {
    app<AppNavigator>().pushNamed(AccountNinScreen.route);
  }
}
