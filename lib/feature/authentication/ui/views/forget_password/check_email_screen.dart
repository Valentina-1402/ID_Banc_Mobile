// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password/change_password_screen.dart';

class CheckEmailScreen extends StatefulWidget {
  const CheckEmailScreen({super.key, required this.emailAddress});

  final String emailAddress;

  static const route = 'check_email_screen';

  @override
  State<CheckEmailScreen> createState() => _CheckEmailScreenState();
}

class _CheckEmailScreenState extends State<CheckEmailScreen> {
  @override
  void initState() {
    super.initState();
    waitAndExec(duration: Duration(seconds: 2), () {
      app<AppNavigator>().pushNamed(
        ChangePasswordScreen.route,
        arguments: {'emailAddress': widget.emailAddress},
      );
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Spacer(flex: 4),
          CircularContainer(
            asset: SvgAssets.emailIcon,
            assetSize: 20,
            assetColor: Colors.white,
            color: kCircleColor,
            size: 64,
          ),
          SizedBox(height: 30),
          HeadingText("Check your email"),
          Padding(
            padding: EdgeInsets.only(left: 24, top: 8, right: 24, bottom: 16),
            child: AppText(
              "Please check your mail for your ID Banc otp password reset code.",
              color: kDarkGreyTextColor,
              align: TextAlign.center,
            ),
          ),
          Container(
            height: 38,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: kCircleAssetColor,
            ),
            margin: EdgeInsets.symmetric(horizontal: 40),
            child: Center(
              child: AppText(widget.emailAddress,
                  size: 15, weight: FontWeight.w500),
            ),
          ),
          Spacer(flex: 1),
          Text.rich(
            TextSpan(
              text: "Not your email? click here to change email",
              style: TextStyle(
                color: kContrastColor,
                fontSize: 15,
                fontFamily: "Rethink Sans",
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () => app<AppNavigator>().pop(),
            ),
            textAlign: TextAlign.center,
          ),
          Spacer(flex: 3),
        ],
      ),
    );
  }
}
