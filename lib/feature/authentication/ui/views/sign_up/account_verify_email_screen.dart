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
// import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_created_screen.dart';
// import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verify_phone_screen.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';

class AccountVerifyEmailScreen extends StatefulWidget {
  const AccountVerifyEmailScreen({super.key, required this.emailAddress});

  final String emailAddress;

  static const route = 'account_verify_email_screen';

  @override
  State<AccountVerifyEmailScreen> createState() =>
      _AccountVerifyEmailScreenState();
}

class _AccountVerifyEmailScreenState extends State<AccountVerifyEmailScreen> {
  final TextEditingController _verifyEmailController = TextEditingController();

  String? _otpError;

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
    final size = MediaQuery.of(context).size;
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
              app<AppNavigator>()
                  .pushNamedAndRemoveUntil(AccountCreatedScreen.route);

              // app<AppNavigator>().pushNamedAndRemoveUntil(DashboardHome.route);
            }
            if (state is AuthenticationError) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<MessageService>().showError(context, state.errorMessage);
              _clearFields();
            }
            if (state is ResendSuccessful) {
              _startCountdown();
            }
          },
          builder: (context, state) {
            // final isLoading = state is Authenticating;
            // final resent = state is ResendSuccessful;
            return SingleChildScrollView(
              child: Container(
                width: double.infinity,
                height: size.height,
                padding: EdgeInsets.symmetric(vertical: 32, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircularContainer(
                      asset: SvgAssets.emailIcon,
                      assetSize: 16,
                      color: kCircleAssetColor,
                      size: 64,
                    ),
                    SizedBox(height: 30),
                    HeadingText("Verify Email Address"),
                    Padding(
                      padding: EdgeInsets.only(top: 5, bottom: 40),
                      child: Text.rich(
                        TextSpan(
                          text:
                              "To confirm your account, enter the six digit code we sent to ",
                          style: TextStyle(
                            color: kDarkGreyTextColor,
                            fontFamily: 'Rethink Sans',
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                          children: [
                            TextSpan(
                              text: widget.emailAddress,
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
                    InputGroup(
                      controller: _verifyEmailController,
                      label: "Verify Email",
                      hint: "Enter 6-digit code",
                      error: _otpError,
                      type: TextInputType.number,
                      action: TextInputAction.done,
                      suffix: _pasteCode,
                      onFieldSubmitted: (_) => _didTapContinue(),
                      onChange: (str) => _clearError(),
                    ),
                    SizedBox(height: 10),
                    AppText(
                      "The verification may take a few moments to arrive. If you don’t see the email, please check your spam folder or request a new code.",
                      color: kDarkGreyTextColor,
                      align: TextAlign.start,
                      size: 15,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 25, bottom: 5.0),
                      child: AppButton.elevated(
                        text: "Verify Email",
                        // isLoading: isLoading,
                        onTap: _didTapContinue,
                      ),
                    ),
                    // SizedBox(height: 5),
                    AppButton.outlined(
                      text: isTimer
                          ? "Resend Code ($_durationInSec sec)"
                          : "Resend Code",
                      disabled: isTimer,
                      foregroundColor:
                          isTimer ? kDisabledColor : kContrastColor,
                      onTap: isTimer ? () {} : _resendEmail,
                    ),
                    Spacer(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _clearFields() {
    setState(() {
      _verifyEmailController.clear();
    });
  }

  void _clearError() {
    setState(() {
      _otpError = null;
    });
  }

  Widget get _pasteCode {
    return GestureDetector(
      onTap: () {},
      child: SizedBox(
        width: 72,
        child: Center(
          child: AppText(
            "Paste",
            weight: FontWeight.w500,
            size: 15,
          ),
        ),
      ),
    );
  }

  void _didTapContinue() {
    FocusScope.of(context).unfocus();
    final code = _verifyEmailController.text.trim();

    setState(() {
      _otpError = code.isEmpty ? "Invalid verification code" : null;
    });

    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(VerifyEmail(code));
  }

  void _resendEmail() {
    FocusScope.of(context).unfocus();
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
