// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verification_method_screen.dart';

class AccountVerificationTemplateScreen extends StatelessWidget {
  const AccountVerificationTemplateScreen({super.key});

  static const route = 'account_verification_template_screen';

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
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Spacer(),
                AppText(
                  "To verify it’s really you, we check your application against a photo of your ID and a selfie of you payed account",
                  size: 24,
                  weight: FontWeight.w700,
                  color: kContrastColor,
                  align: TextAlign.center,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 15),
                AppText(
                  "This way we can be sure someone isn’t trying to set up an account in your name.",
                  size: 15,
                  weight: FontWeight.w400,
                  color: kDarkGreyTextColor,
                  align: TextAlign.center,
                  // align: TextAlign.center,
                ),
                SizedBox(height: 15),
                SvgPicture.asset(SvgAssets.accountTemplate),
                Spacer(flex: 3),
                AppButton.elevated(
                  onTap: () => {
                    app<AppNavigator>()
                        .pushNamed(AccountVerificationScreen.route)
                  },
                  text: "Okay, got that",
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
