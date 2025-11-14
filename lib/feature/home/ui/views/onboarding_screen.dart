// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const route = 'onboarding_screen';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            color: kPrimaryColor2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: 80),
                Image.asset(
                  ImageAssets.idWhite,
                  width: 71,
                  height: 15,
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: HeadingText(
                    "Make payments\nthe smart way.",
                    size: 24,
                    weight: FontWeight.w600,
                    align: TextAlign.center,
                    color: kWhite,
                  ),
                ),
                AppText(
                  "Receive and make payments at your favourite\nplaces. Get loads of discount, cash back and more.",
                  weight: FontWeight.w500,
                  size: 14,
                  align: TextAlign.center,
                  color: kWhite,
                ),
                Spacer(),
                Padding(
                  padding: EdgeInsets.only(right: 20, left: 20),
                  child: AppButton.elevated(
                    onTap: () {
                      app<AppPreferences>().hasBoarded = true;
                      app<AppNavigator>().pushNamed(SignInScreen.route);
                    },
                    text: "SIGN IN",
                    foregroundColor: kPrimaryColor2,
                    backgroundColor: kWhite,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 20, left: 20, bottom: 40),
                  child: AppButton.flat(
                    onTap: () {
                      app<AppPreferences>().hasBoarded = true;
                      app<AppNavigator>().pushNamed(SignUpScreen.route);
                    },
                    text: "SIGN UP",
                    foregroundColor: kWhite,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 210,
            left: 0,
            child: SvgPicture.asset(
              SvgAssets.houseLeft,
              color: kWhite,
            ),
          ),
          Positioned(
            top: 180,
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
