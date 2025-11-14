// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';

import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in/account_verify_otp_screen.dart';

class AccountOtpLoginScreen extends StatefulWidget {
  const AccountOtpLoginScreen({super.key});

  static const route = 'account_otp_login_screen';

  @override
  State<AccountOtpLoginScreen> createState() => _AccountOtpLoginScreenState();
}

class _AccountOtpLoginScreenState extends State<AccountOtpLoginScreen> {
  final TextEditingController _phoneNumberController = TextEditingController();

  final _phoneNumberFocus = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(hasLeading: true),
      backgroundColor: kWhite,
      body: BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is Authenticated) {
            // final profileBloc = context.read<AccountProfileBloc>();
            // // profileBloc.add(AddAccountProfiles(state.accountProfiles));
            // app<AppNavigator>().pushReplacementNamed(DashboardHome.route);
          }
          if (state is AuthenticationError) {
            app<MessageService>().showError(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          final isLoading = state is Authenticating;
          return SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeadingText(
                  "Log in with OTP",
                  size: 24,
                ),
                SizedBox(height: 5),
                AppText(
                  'Enter your phone number to continue',
                  color: kDarkGreyTextColor,
                ),
                SizedBox(height: 40),
                InputGroup(
                  controller: _phoneNumberController,
                  label: "Phone Number",
                  hint: "e.g. 09078072960",
                  // error: _emailError,
                  type: TextInputType.number,
                  action: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_phoneNumberFocus),
                  onChange: (str) => (),
                  prefix: _nigeriaFlag,
                ),
                SizedBox(height: 15),
                AppButton.elevated(
                  text: "Next",
                  // isLoading: isLoading,
                  onTap: () => {
                    app<AppNavigator>().pushNamed(AccountVerifyOtpScreen.route)
                  },
                ),
                SizedBox(height: 25),
                Text.rich(
                  TextSpan(
                    text: "Sign in with password",
                    style: TextStyle(
                      color: kDarkGreyTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Rethink Sans",
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => (app<AppNavigator>().pop()),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget get _nigeriaFlag {
    return SizedBox(
      width: 100,
      child: Row(
        children: [
          SizedBox(width: 15),
          SvgPicture.asset(SvgAssets.nigeriaSquare),
          SizedBox(width: 5),
          AppText("+234", size: 14, weight: FontWeight.w600),
          SizedBox(width: 3),
          Icon(CupertinoIcons.chevron_down, size: 12, color: kContrastColor),
          Expanded(
            child: Center(
              child: Container(
                height: 24,
                width: 1,
                color: kBorderColor,
              ),
            ),
          )
        ],
      ),
    );
  }

  // Widget get _chevronDownArrow {
  //   return SizedBox(
  //     width: 28,
  //     child: Center(child: Icon(CupertinoIcons.chevron_down, size: 16)),
  //   );
  // }
}
