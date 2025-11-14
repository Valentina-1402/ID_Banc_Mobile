// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:async';

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_created_screen.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:pinput/pinput.dart';

class AccountVerifyPhoneScreen extends StatefulWidget {
  const AccountVerifyPhoneScreen({super.key, required this.phoneNumber});

  final String phoneNumber;

  static const route = 'account_verify_phone_screen';

  @override
  State<AccountVerifyPhoneScreen> createState() =>
      _AccountVerifyPhoneScreenState();
}

class _AccountVerifyPhoneScreenState extends State<AccountVerifyPhoneScreen> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();

  bool isTimer = false;
  int timerCount = 20;

  Timer? _countdownTimer;
  int _durationInSec = 20;

  void _startCountdown() {
    final oneSec = Duration(seconds: 1);
    _countdownTimer = Timer.periodic(oneSec, (timer) {
      if (_durationInSec == 0) {
        setState(() {
          timer.cancel();
          isTimer = false;
        });
      } else {
        setState(() => _durationInSec--);
      }
    });
  }

  _closeKeyboard() {
    setState(() {
      FocusScope.of(context).unfocus();
    });
  }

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
      body: GestureDetector(
        onTap: () => _closeKeyboard(),
        child: BlocConsumer<AuthenticationBloc, AuthenticationState>(
          listener: (context, state) {
            if (state is Authenticating) {
              MyApp.of(context)?.showLoaderOverlay("Creating your account...");
            }
            if (state is VerifiedAuthentication) {
              // app<AppPreferences>().onboardingLastRoute =
              //     AccountVerifyPhoneScreen.route;
              MyApp.of(context)?.hideLoaderOverLay();
              app<AppNavigator>().pushNamed(AccountCreatedScreen.route);
            }
            if (state is AuthenticationError) {
              app<MessageService>().showError(context, state.errorMessage);
              _clearFields();
            }
            if (state is ResendSuccessful) {
              _startCountdown();
            }
          },
          builder: (context, state) {
            return Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 32, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircularContainer(
                    asset: SvgAssets.phoneIcon,
                    assetSize: 22,
                    color: kCircleAssetColor,
                    size: 64,
                  ),
                  SizedBox(height: 30),
                  HeadingText(
                    "Verify Phone Number",
                    // align: TextAlign.start,
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 5, bottom: 30),
                    child: Text.rich(
                      TextSpan(
                        text:
                            "For security we need to ensure it’s really you. Please enter the 6-digit code we sent to ",
                        style: TextStyle(
                          color: kDarkGreyTextColor,
                          fontFamily: 'Rethink Sans',
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(
                            text: widget.phoneNumber,
                            style: TextStyle(
                              color: kContrastColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.start,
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
                        border:
                            Border.all(color: kFormFieldStrokeColor, width: 1),
                      ),
                    ),
                    submittedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        borderRadius: BorderRadius.circular(12),
                        border:
                            Border.all(color: kFormFieldStrokeColor, width: 1),
                      ),
                    ),
                    errorPinTheme: defaultPinTheme.copyBorderWith(
                      border: Border.all(color: Colors.redAccent),
                    ),
                  ),
                  SizedBox(height: 30),
                  AppText(
                    "ID Banc may use your phone number to call or send text messages with information regarding your account.",
                    color: kDarkGreyTextColor,
                    align: TextAlign.start,
                    size: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 25, bottom: 5.0),
                    child: AppButton.elevated(
                      text: "Verify Phone Number",
                      onTap: _didTapContinue,
                    ),
                  ),
                  // SizedBox(height: 5),
                  AppButton.outlined(
                    text: isTimer
                        ? "Resend Code ($_durationInSec sec)"
                        : "Resend Code",
                    disabled: isTimer,
                    foregroundColor: isTimer ? kDisabledColor : kContrastColor,
                    onTap: isTimer ? () {} : _resendEmail,
                  ),
                  Spacer(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _clearFields() {
    setState(() {
      pinController.clear();
    });
  }

  void _didTapContinue() {
    final code = pinController.text.trim();
    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(VerifyEmail(code));
  }

  void _resendEmail() {
    HapticFeedback.mediumImpact();
    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(ResendVerificationEmail());
    setState(() {
      _durationInSec = 20;
      isTimer = true;
    });
    _startCountdown();
  }
}
