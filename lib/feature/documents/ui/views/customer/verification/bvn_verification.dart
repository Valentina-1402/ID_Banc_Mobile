// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_liveness_check_screen.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';

class BvnVerificationScreen extends StatefulWidget {
  const BvnVerificationScreen({super.key});

  static const route = 'bvn_verification_screen';

  @override
  State<BvnVerificationScreen> createState() => _BvnVerificationScreenState();
}

class _BvnVerificationScreenState extends State<BvnVerificationScreen> {
  final _bvnController = TextEditingController();

  String? _bvnError;

  Method? _selectedMethod;
  ExternalServiceResponseData? _optionsInfo;

  _closeKeyboard() {
    setState(() {
      FocusScope.of(context).unfocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Verify your profile",
      ),
      body: GestureDetector(
        onTap: () => _closeKeyboard(),
        child: BlocConsumer<AuthenticationBloc, AuthenticationState>(
          listener: (context, state) {
            if (state is VerifyingBvn) {
              MyApp.of(context)?.showLoaderOverlay("Verifying your bvn...");
            }
            if (state is CheckBvnSuccessful) {
              MyApp.of(context)?.hideLoaderOverLay();
              showStatusUpdate(
                buttonTitle: "Begin Liveness Check",
                message:
                    "You have successfully verified your Bank Verification number, please proceed to your liveness check.",
                title: "BVN Verified!",
                buttonTapped: successAction,
                context: context,
              );
            }
            if (state is BvnVerificationError) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<MessageService>().showError(context, state.errMsg);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              child: Column(children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HeadingText("What’s your BVN?"),
                      SizedBox(height: 10),
                      AppText(
                        "The BVN or Bank verification number is an 11- "
                        "digit number that is unique to each individual, "
                        "but the same across all bank institutions for the "
                        "same individual.",
                        size: 16,
                        weight: FontWeight.w400,
                      ),
                      SizedBox(height: 30),
                      RequiredInputGroup(
                        controller: _bvnController,
                        label: "BVN",
                        hint: "Enter bank verification number",
                        error: _bvnError,
                        onChange: (value) {
                          setState(() => _bvnError = null);
                        },
                        type: TextInputType.number,
                        action: TextInputAction.done,
                      ),
                      // Spacer(),
                      SizedBox(height: 20),
                      AppButton.elevated(
                        onTap: _continue,
                        // isLoading: loading,
                        disabled: _bvnController.text.length != 11,
                        text: "Verify BVN",
                      )
                    ],
                  ),
                ),
              ]),
            );
          },
        ),
      ),
    );
  }

  // void _showOtpOption(ExternalServiceResponseData? options) {
  //   FocusScope.of(context).unfocus();
  //   waitAndExec(duration: Duration(milliseconds: 500), () {
  //     final bvn = _bvnController.text.trim();
  //     if (bvn.isEmpty) {
  //       setState(() => _bvnError = "BVN required");
  //       return;
  //     }

  //     showModalBottomSheet(
  //       context: context,
  //       isScrollControlled: true,
  //       builder: (context) => OTPVerificationOptionSheet(
  //         options: options,
  //       ),
  //     );
  //   });
  // }

  void _continue() {
    final authBloc = context.read<AuthenticationBloc>();
    final bvn = _bvnController.text.trim();
    const customerReference = "bvn";

    if (bvn.isEmpty || bvn.length != 11) {
      setState(() => _bvnError = "Invalid BVN");
      return;
    }
    authBloc.add(VerifyBvn(bvn, customerReference));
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
}
