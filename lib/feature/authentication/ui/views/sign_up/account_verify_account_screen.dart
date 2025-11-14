// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';

import '../../../../../core/core.dart';

class AccountVerifyAccountScreen extends StatefulWidget {
  const AccountVerifyAccountScreen(
      {super.key, required this.email, required this.otpId});

  final String email;
  final String otpId;

  static const route = 'account_verify_account_screen';

  @override
  State<AccountVerifyAccountScreen> createState() =>
      _AccountVerifyAccountScreenState();
}

class _AccountVerifyAccountScreenState
    extends State<AccountVerifyAccountScreen> {
  final TextEditingController _otpController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _emailError;

  final _passwordFocus = FocusNode();

  late AuthenticationBloc _authBloc;

  bool _isStrongPassword = false;
  bool _obscure = true;
  String? _passwordError;

  _closeKeyboard() {
    setState(() => FocusScope.of(context).unfocus());
  }

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthenticationBloc>();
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
            MyApp.of(context)?.showLoaderOverlay("Activating account...");
          }
          if (state is VerifyAccountActivate) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<MessageService>()
                .showSuccessMsg(context, "Account Activated Successfully!");
            app<AppPreferences>().hasBoarded = true;
            waitAndExec(duration: Duration(seconds: 4), () {
              app<AppNavigator>().pushReplacementNamed(SignInScreen.route);
            });
          }
          if (state is AuthenticationError) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<MessageService>().showError(context, state.errorMessage);
          }
        }, builder: (context, state) {
          return SingleChildScrollView(
            child: Container(
              width: double.infinity,
              height: size.height,
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeadingText("Create a Password"),
                  Padding(
                    padding: EdgeInsets.only(top: 5, bottom: 40),
                    child: AppText(
                      "Password will be used to secure your account and also encrypt your documents.",
                      color: kDarkGreyTextColor,
                      align: TextAlign.start,
                    ),
                  ),
                  InputGroup(
                    controller: _otpController,
                    label: "Otp Code",
                    hint: "Enter otp code",
                    error: _emailError,
                    type: TextInputType.number,
                    action: TextInputAction.next,
                    onFieldSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(_passwordFocus),
                    onChange: (str) => _clearError(),
                  ),
                  SizedBox(height: 17),
                  Padding(
                    padding: EdgeInsets.only(bottom: 14.0),
                    child: AppText("New Password",
                        size: 16, weight: FontWeight.w600),
                  ),
                  AppTextField(
                    controller: _passwordController,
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
                  SizedBox(height: 25),
                  AppButton.elevated(
                    text: "Continue",
                    disabled: _otpController.text.isEmpty ||
                        _passwordController.text.isEmpty,
                    onTap: _didTapSecureAccount,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  void _clearError() {
    setState(() => _emailError = null);
  }

  void _didTapSecureAccount() {
    final password = _passwordController.text.trim();
    final code = _otpController.text.trim();

    final activateAccountInput = ActivateAccountInput(
      newPassword: password,
      otpCode: code,
      emailAddress: widget.email,
      otpIdentifier: widget.otpId,
    );

    _authBloc
        .add(VerifyActivateaccount(activateAccountInput: activateAccountInput));
  }
}
