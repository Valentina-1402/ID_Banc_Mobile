// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:async';

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';
import 'package:pinput/pinput.dart';

class AccountBvnOtpVeirifcationScreen extends StatefulWidget {
  const AccountBvnOtpVeirifcationScreen(
      {super.key,
      required this.otpMethod,
      required this.sessionId,
      required this.bvn});

  static const route = 'account_bvn_otp_verification_screen';

  final Method otpMethod;
  final String sessionId;
  final String bvn;

  @override
  State<AccountBvnOtpVeirifcationScreen> createState() =>
      _AccountBvnOtpVeirifcationScreenState();
}

class _AccountBvnOtpVeirifcationScreenState
    extends State<AccountBvnOtpVeirifcationScreen> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();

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
            if (state is VerifyingBvnOtp) {
              MyApp.of(context)?.showLoaderOverlay("Verifying bvn otp...");
            }
            if (state is VerifyBvnSuccessful) {
              MyApp.of(context)?.hideLoaderOverLay();
              showStatusUpdate(
                buttonTitle: "Continue",
                message:
                    "You have successfully verified your BVN number, please proceed to verify your identity.",
                title: "BVN Verified!",
                buttonTapped: successAction,
                context: context,
              );
            }
            if (state is BvnVerificationError) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<MessageService>().showError(context, state.errMsg);
              _clearFields();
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
                    asset: widget.otpMethod.hint!.contains("@")
                        ? SvgAssets.email
                        : SvgAssets.callUs,
                    assetSize: 20,
                    color: kCircleAssetColor,
                    size: 56,
                  ),
                  SizedBox(height: 30),
                  HeadingText("Enter Verification Code"),
                  Padding(
                    padding: EdgeInsets.only(top: 5, bottom: 40),
                    child: Text.rich(
                      TextSpan(
                        text: "A code was sent to ",
                        style: TextStyle(
                          color: kDarkGreyTextColor,
                          fontFamily: 'Rethink Sans',
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(
                            text: _getRecipientType(widget.otpMethod.hint!),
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
                  Padding(
                    padding: const EdgeInsets.only(top: 25, bottom: 5.0),
                    child: AppButton.elevated(
                      text: widget.otpMethod.hint!.contains("@")
                          ? "Verify Email Address"
                          : "Verify Phone Number",
                      // isLoading: isLoading,
                      onTap: _didTapContinue,
                    ),
                  ),
                  // SizedBox(height: 5),
                  Spacer(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  successAction() =>
      app<AppNavigator>().pushNamedAndRemoveUntil(DashboardHome.route);

  showStatusUpdate({
    required final String title,
    required final String message,
    required final String buttonTitle,
    IconData icon = Icons.check,
    Color iconBgColor = kCircleColor,
    required VoidCallback buttonTapped,
    required BuildContext context,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(24),
          color: kWhite,
          child: Column(
            children: [
              Spacer(),
              StatusWidget(
                  color: iconBgColor,
                  icon: Icon(icon, color: kWhite, size: 36)),
              Padding(
                padding: EdgeInsets.only(top: 40, bottom: 12),
                child: HeadingText(title.value),
              ),
              AppText(
                message.value,
                size: 16,
                align: TextAlign.center,
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: AppButton.elevated(
                  text: buttonTitle,
                  onTap: buttonTapped,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _clearFields() {
    setState(() {
      pinController.clear();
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
    final code = pinController.text.trim();
    const customerrReference = "bvn";

    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(
        VerifyBvnOtp(widget.bvn, customerrReference, widget.sessionId, code));
  }

  String _getRecipientType(String hint) {
    if (hint.contains("@")) {
      return _extractEmailAddress(hint);
    } else {
      return _extractPhoneNumber(hint);
    }
  }

  String _extractEmailAddress(String hint) {
    final startIndex = hint.indexOf("to ") + 3;
    final endIndex = hint.indexOf("@") + 1;
    return hint.substring(startIndex, endIndex);
  }

  String _extractPhoneNumber(String hint) {
    final startIndex = hint.indexOf("to ") + 3;
    return hint.substring(startIndex);
  }
}
