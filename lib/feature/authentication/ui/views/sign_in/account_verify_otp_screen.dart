// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_created_screen.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:pinput/pinput.dart';

class AccountVerifyOtpScreen extends StatefulWidget {
  const AccountVerifyOtpScreen({super.key});

  static const route = 'account_verify_otp_screen';

  @override
  State<AccountVerifyOtpScreen> createState() => _AccountVerifyOtpScreenState();
}

class _AccountVerifyOtpScreenState extends State<AccountVerifyOtpScreen> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 52,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 18,
        fontFamily: 'Rethink Sans',
        fontWeight: FontWeight.w500,
        color: kContrastColor,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kFormFieldStrokeColor, width: 1),
      ),
    );

    return Scaffold(
      appBar: CustomAppBar(hasLeading: true),
      backgroundColor: kWhite,
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 32, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeadingText(
              "Enter 6-digit code",
              // align: TextAlign.start,
            ),
            Padding(
              padding: EdgeInsets.only(top: 5, bottom: 30),
              child: AppText(
                "To login to your account please enter the OTP we sent to +2349078072960",
                color: kDarkGreyTextColor,
                align: TextAlign.start,
              ),
            ),
            Pinput(
              controller: pinController,
              focusNode: focusNode,
              androidSmsAutofillMethod:
                  AndroidSmsAutofillMethod.smsUserConsentApi,
              listenForMultipleSmsOnAndroid: true,
              defaultPinTheme: defaultPinTheme,
              keyboardType: TextInputType.number,
              closeKeyboardWhenCompleted: true,
              separatorBuilder: (index) => const SizedBox(width: 8),
              hapticFeedbackType: HapticFeedbackType.lightImpact,
              length: 6,
              onCompleted: (pin) {
                // _didTapSignIn();
              },
              // onChanged: (value) {
              //   debugPrint('onChanged: $value');
              // },
              cursor: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 2,
                    height: 22,
                    color: kContrastColor,
                  ),
                ],
              ),
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kContrastColor, width: 1),
                ),
              ),
              disabledPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kFormFieldStrokeColor, width: 1),
                ),
              ),
              submittedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kFormFieldStrokeColor, width: 1),
                ),
              ),
              errorPinTheme: defaultPinTheme.copyBorderWith(
                border: Border.all(color: Colors.redAccent),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(bottom: 5.0),
              child: AppButton.elevated(
                text: "Login",
                onTap: () {
                  // app<AppNavigator>().pushNamed(AccountCreatedScreen.route);
                  // MyApp.of(context)
                  //     ?.showLoaderOverlay("Creating your account...");
                },
              ),
            ),
            AppButton.outlined(
              text: "Resend Code",
              onTap: () {
                // app<AppNavigator>().pushNamed(SignInScreen.route);
              },
            ),
            SizedBox(height: 35),
            // Center(
            //   child: Text.rich(
            //     TextSpan(
            //       text: "Sign in with password",
            //       style: TextStyle(
            //         color: kDarkGreyTextColor,
            //         fontSize: 16,
            //         fontWeight: FontWeight.w500,
            //         fontFamily: "Rethink Sans",
            //         decoration: TextDecoration.underline,
            //       ),
            //       recognizer: TapGestureRecognizer()
            //         ..onTap =
            //             () => (app<AppNavigator>().pushNamed(SignInScreen.route)),
            //     ),
            //   ),
            // ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
