// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verification_template_screen.dart';

class AccountVerificationInfoScreen extends StatelessWidget {
  const AccountVerificationInfoScreen({super.key});

  static const route = 'account_verification_info_screen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 48, horizontal: 24),
        child: Column(children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacer(),
                Image.asset(
                  ImageAssets.cbn,
                  width: 54.24,
                  height: 72,
                ),
                SizedBox(height: 35),
                AppText(
                  "In accordance with CBN regulations "
                  "there are certain levels of compliance "
                  "and documentation evidence you will "
                  "need to supply to start using your "
                  "payed account",
                  size: 18,
                  weight: FontWeight.w600,
                  color: kContrastColor,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 15),
                AppText(
                  "Each account Tier has its own requirements "
                  "and benefits. The higher your Tier, the more "
                  "you can do with your account.",
                  size: 15,
                  weight: FontWeight.w400,
                  color: kDarkGreyColor,
                  // align: TextAlign.center,
                ),
                Spacer(flex: 3),
                AppButton.elevated(
                  onTap: () => {
                    app<AppNavigator>()
                        .pushNamed(AccountVerificationTemplateScreen.route)
                  },
                  text: "Continue",
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
