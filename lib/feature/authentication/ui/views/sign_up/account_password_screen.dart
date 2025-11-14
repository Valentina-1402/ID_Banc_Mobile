// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verify_email_screen.dart';

class AccountPasswordScreen extends StatefulWidget {
  const AccountPasswordScreen({super.key});

  static const route = 'account_password_screen';

  @override
  State<AccountPasswordScreen> createState() => _AccountPasswordScreenState();
}

class _AccountPasswordScreenState extends State<AccountPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();

  bool _isStrongPassword = false;
  bool _obscure = true;
  String? _passwordError;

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
              MyApp.of(context)?.showLoaderOverlay("Signing up...");
            }
            if (state is SignUpSuccessful) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<AppPreferences>().onboardingLastRoute =
                  AccountVerifyEmailScreen.route;
              app<AppNavigator>().pushReplacementNamed(
                AccountVerifyEmailScreen.route,
                arguments: {
                  'emailAddress': state.requestBody?.emailAddress.value
                },
              );
            }
            if (state is AuthenticationError) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<MessageService>().showError(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            // final isLoading = state is Authenticating;
            return SingleChildScrollView(
              child: Container(
                width: double.infinity,
                height: size.height,
                padding: EdgeInsets.all(24),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HeadingText("Create a Password"),
                        Padding(
                          padding: EdgeInsets.only(top: 5, bottom: 30),
                          child: AppText(
                            "Password will be used to secure your account and also encrypt your documents.",
                            color: kDarkGreyTextColor,
                            align: TextAlign.start,
                          ),
                        ),
                        // SizedBox(height: 10),
                        Padding(
                          padding: EdgeInsets.only(bottom: 14.0),
                          child: AppText("Password",
                              size: 16, weight: FontWeight.w600),
                        ),
                        AppTextField(
                          controller: _passwordController,
                          hint: "Enter password",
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
                      top: size.height * 0.38,
                      child: SizedBox(
                        width: size.width,
                        child: AppButton.elevated(
                          text: "Create Password",
                          // isLoading: isLoading,
                          disabled: _passwordController.text.isEmpty,
                          onTap: _didTapSecureAccount,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _didTapSecureAccount() {
    FocusScope.of(context).unfocus();
    final password = _passwordController.text.trim();

    if (!password.isValidPassword) {
      setState(() => _passwordError =
          "Password is weak, enter at least 8 characters, containing "
              "an uppercase, lowercase letter and a number.");
      return;
    } else {
      setState(() => _isStrongPassword = true);
    }

    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(SignUpEvent(password));
  }
}
