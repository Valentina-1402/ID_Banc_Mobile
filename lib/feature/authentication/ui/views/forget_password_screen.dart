// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';

import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password/change_password_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password/check_email_screen.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  static const route = 'forget_password_screen';

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  // final _emailFocusNode = FocusNode();

  String? _emailError;

  _closeKeyboard() {
    setState(() {
      FocusScope.of(context).unfocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(hasLeading: true),
      backgroundColor: kWhite,
      body: BlocConsumer<AuthenticationBloc, AuthenticationState>(
          listener: (context, state) {
        if (state is Authenticating) {
          MyApp.of(context)?.showLoaderOverlay("Verifying email...");
        }
        if (state is PasswordResetCodeSentSuccessfully) {
          MyApp.of(context)?.hideLoaderOverLay();
          app<AppNavigator>().pushNamed(
            CheckEmailScreen.route,
            arguments: {'emailAddress': _emailController.text},
          );
        }
        if (state is AuthenticationError) {
          MyApp.of(context)?.hideLoaderOverLay();
          app<MessageService>().showError(context, state.errorMessage);
        }
      }, builder: (context, state) {
        return GestureDetector(
          onTap: () => _closeKeyboard(),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeadingText(
                  "Reset your password",
                  size: 24,
                ),
                SizedBox(height: 5),
                AppText(
                  'Enter the email address associated with your ID Banc Account.',
                  color: kDarkGreyTextColor,
                ),
                SizedBox(height: 40),
                InputGroup(
                  controller: _emailController,
                  label: "Email address",
                  hint: "Enter your email",
                  error: _emailError,
                  type: TextInputType.emailAddress,
                  action: TextInputAction.next,
                  onFieldSubmitted: (_) => _didTapContinue(),
                  onChange: (str) => _clearError(),
                ),
                SizedBox(height: 15),
                AppButton.elevated(
                  text: "Reset Password",
                  disabled: _emailController.text.isEmpty,
                  // isLoading: isLoading,
                  onTap: _didTapContinue,
                ),
                // SizedBox(height: 25),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Expanded(child: Divider(color: kBorderColor)),
                //     Padding(
                //       padding: const EdgeInsets.symmetric(horizontal: 8.0),
                //       child: AppText(
                //         "Or, continue with",
                //         weight: FontWeight.w600,
                //         color: kContrastColor,
                //       ),
                //     ),
                //     Expanded(child: Divider(color: kBorderColor)),
                //   ],
                // ),
                // SizedBox(height: 25),
                // AppButton.outlined(
                //   text: "One Time Password (OTP)",
                //   weight: FontWeight.w700,
                //   fontSize: 16,
                //   icon: SvgPicture.asset(SvgAssets.phoneIcon),
                //   onTap: () => {
                //     app<AppNavigator>().pushNamed(AccountOtpLoginScreen.route)
                //   },
                // ),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _clearError() {
    setState(() => _emailError = null);
  }

  void _didTapContinue() {
    FocusScope.of(context).unfocus();
    final emailAddress = _emailController.text.trim();

    setState(() {
      _emailError = emailAddress.isEmpty ? "Email Address is required" : null;
    });

    if (!emailAddress.isValidEmail) {
      setState(() => _emailError = "Invalid email format");
    }

    if (_emailError != null) {
      return;
    }

    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(SendResetPasswordOtp(email: emailAddress));
  }
}
