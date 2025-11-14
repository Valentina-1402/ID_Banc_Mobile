// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password/account_password_changed_screen.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key, required this.emailAddress});

  final String emailAddress;

  static const route = 'change_password_screen';

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();

  bool _isStrongPassword = false;
  bool _obscure = true;

  bool _obscureOld = true;

  final _newPasswordFocus = FocusNode();

  String? _passwordError;
  // String? _oldPasswordError;

  String? _otpError;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(hasLeading: true),
      backgroundColor: kWhite,
      body: BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is Authenticating) {
            MyApp.of(context)
                ?.showLoaderOverlay("Storing your new password...");
          }
          if (state is PasswordResetSuccessful) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<AppNavigator>().pushNamed(AccountPasswordChangedScreen.route);
          }
          if (state is AuthenticationError) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<MessageService>().showError(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          return Container(
            width: double.infinity,
            height: size.height,
            padding: EdgeInsets.all(20),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeadingText("Change Password"),
                    Padding(
                      padding: EdgeInsets.only(top: 5, bottom: 30),
                      child: AppText(
                        "Create a new password to secure your ID Banc account.",
                        color: kDarkGreyTextColor,
                        align: TextAlign.start,
                      ),
                    ),
                    // SizedBox(height: 10),
                    InputGroup(
                      controller: _otpController,
                      label: "Otp code",
                      hint: "Enter otp code",
                      error: _otpError,
                      type: TextInputType.number,
                      action: TextInputAction.next,
                      onFieldSubmitted: (_) => FocusScope.of(context)
                          .requestFocus(_newPasswordFocus),
                      onChange: (str) => (),
                    ),
                    SizedBox(height: 25),
                    Divider(thickness: 1, color: kBorderColor),
                    SizedBox(height: 25),
                    Padding(
                      padding: EdgeInsets.only(bottom: 14.0),
                      child: AppText("New Password",
                          size: 16, weight: FontWeight.w600),
                    ),
                    AppTextField(
                      controller: _newPasswordController,
                      hint: "Enter new password",
                      obscure: _obscure,
                      hasError: _passwordError != null,
                      inputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _didTapSecureAccount(),
                      onChange: (str) => setState(() {
                        if (str!.isValidPassword) {
                          _isStrongPassword = true;
                        } else {
                          _passwordError = null;
                          _isStrongPassword = false;
                        }
                      }),
                      suffix: GestureDetector(
                        onTap: () => setState(() => _obscure = !_obscure),
                        child: SizedBox(
                          width: 72,
                          child: Center(
                            child: AppText(
                              _obscure ? "Show" : "Hide",
                              size: 14,
                              weight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    if (_isStrongPassword && _obscure)
                      AppText(
                        "Good to go!",
                        color: kDarkGreyTextColor,
                        size: 15,
                      ),
                    if (_isStrongPassword && !_obscure)
                      AppText(
                        "Good to go!",
                        color: kDarkGreyTextColor,
                        size: 15,
                      ),
                    if (!_isStrongPassword && _passwordError == null) ...[
                      AppText(
                        "Your password must be at least 8 characters, include a number, an uppercase letter and a lowercase letter.",
                        size: 15,
                        color: kDarkGreyTextColor,
                      )
                    ] else ...[
                      SizedBox(
                        width: double.infinity,
                        child: AppText(
                          _passwordError ?? "",
                          size: 15,
                          color: kErrorColor,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: size.height * 0.55,
                  child: SizedBox(
                    width: size.width,
                    child: AppButton.elevated(
                      text: "Secure Account",
                      // isLoading: ,
                      onTap: _didTapSecureAccount,
                    ),
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  _didTapSecureAccount() {
    FocusScope.of(context).unfocus();
    final otp = _otpController.text.trim();
    final newPassword = _newPasswordController.text.trim();

    setState(() {
      _otpError = otp.isEmpty ? "Otp code is required" : null;
      _passwordError = newPassword.isEmpty ? "New Password is required" : null;
    });

    if (_otpError != null || _passwordError != null) {
      return;
    }

    final otpIdentifier = app<AuthPreferences>().otpId;

    final authBloc = context.read<AuthenticationBloc>();
    final resetOtpReq = ConfirmOtpReq(
      emailAddress: widget.emailAddress,
      otpCode: otp,
      newPassword: newPassword,
      otpIdentifier: otpIdentifier,
    );
    authBloc.add(ConfirmResetOtp(confirmOtpReq: resetOtpReq));
  }
}
