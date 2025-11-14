// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_bvn_otp_verification_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/widgets/option_widget.dart';

class OTPVerificationOptionSheet extends StatefulWidget {
  const OTPVerificationOptionSheet({super.key, required this.options});

  static const route = 'otp_verification_option_sheet';

  // final ValueSetter<Method> proceed;
  final ExternalServiceResponseData? options;

  @override
  State<OTPVerificationOptionSheet> createState() =>
      _OTPVerificationOptionSheetState();
}

class _OTPVerificationOptionSheetState
    extends State<OTPVerificationOptionSheet> {
  Method? _selectedOption;
  late List<Method> otpOptions;

  @override
  void initState() {
    otpOptions = widget.options?.methods ?? [];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height <= 700;

    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
      listener: (context, state) {
        if (state is RequestingOPT) {
          MyApp.of(context)?.showLoaderOverlay("Requesting bvn otp...");
        }
        if (state is OTPRequestSuccessful) {
          MyApp.of(context)?.hideLoaderOverLay();
          // _requestOtp();
        }
        if (state is OTPRequestError) {
          MyApp.of(context)?.hideLoaderOverLay();
          app<MessageService>().showError(context, state.errMsg);
        }
      },
      builder: (context, state) {
        return Container(
          // padding: EdgeInsets.only(
          //     left: 24, top: isSmallScreen ? 36 : 64, right: 24),
          color: kWhite,
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                    left: 24, top: isSmallScreen ? 36 : 64, right: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: IconButton(
                        onPressed: () => app<AppNavigator>().pop(),
                        padding: EdgeInsets.zero,
                        icon: Icon(CupertinoIcons.clear,
                            size: 22, color: kDarkGreyColor),
                      ),
                    ),
                    HeadingText("Verify your BVN"),
                    SizedBox(width: 20, height: 20),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 20, bottom: 40),
                child: AppText(
                  "Choose a method to verify your BVN number",
                  size: 15,
                ),
              ),
              for (var item in otpOptions)
                Padding(
                  padding: EdgeInsets.only(left: 24, right: 24),
                  child: OptionItem(
                    asset: item.method!.contains("phone")
                        ? SvgAssets.callUs
                        : SvgAssets.email,
                    option: item, // Pass the option
                    heading: item.method.value.capitalize,
                    subtitle: item.hint!.contains("@")
                        ? "An OTP code would be sent to the email tied to your BVN account."
                        : "An OTP code would be sent to the phone number tied to your BVN account.",
                    onTap: _selectOption,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  // void _selectOption(Method option) {
  //   final authBloc = context.read<AuthenticationBloc>();
  //   const customerrReference = "bvn";
  //   authBloc.add(RequestOTP(widget.options?.bvn, customerrReference));
  // }

  // void _requestOtp() {
  //   final authBloc = context.read<AuthenticationBloc>();
  //   app<AppNavigator>().pushNamed(
  //     AccountBvnOtpVeirifcationScreen.route,
  //     arguments: {
  //       'sessionId': widget.options?.sessionId,
  //       'bvn': widget.options?.bvn,
  //       'otpMethod': _selectedOption,
  //     },
  //   );
  // }

  void _selectOption(Method option) {
    setState(() => _selectedOption = option);

    app<AppNavigator>().pushNamed(
      AccountBvnOtpVeirifcationScreen.route,
      arguments: {
        'sessionId': widget.options?.sessionId,
        'bvn': widget.options?.bvn,
        'otpMethod': option,
      },
    );
  }
}
