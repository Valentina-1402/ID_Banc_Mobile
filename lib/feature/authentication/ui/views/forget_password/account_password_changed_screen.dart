// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';

class AccountPasswordChangedScreen extends StatelessWidget {
  const AccountPasswordChangedScreen({super.key});

  static const route = 'account_password_changed_screen';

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
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      onPressed: () => {
                        app<AppNavigator>()
                            .pushNamedAndRemoveUntil(SignInScreen.route)
                      },
                      padding: EdgeInsets.zero,
                      icon: Icon(CupertinoIcons.clear,
                          size: 24, color: kDarkGreyColor),
                    ),
                  )
                ],
              ),
              Spacer(),
              CircularContainer(
                asset: SvgAssets.check,
                assetSize: 20,
                color: kCircleColor,
                size: 64,
              ),
              SizedBox(height: 30),
              HeadingText("Password Changed Successfully!"),
              Padding(
                padding: EdgeInsets.only(top: 5),
                child: AppText(
                  "You can now continue to log in.",
                  color: kDarkGreyTextColor,
                  align: TextAlign.center,
                ),
              ),
              Spacer(),
              AppButton.elevated(
                text: "Proceed to Log In",
                onTap: () {
                  app<AppNavigator>()
                      .pushNamedAndRemoveUntil(SignInScreen.route);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
