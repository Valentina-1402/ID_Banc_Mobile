// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, sort_child_properties_last

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/handler/biometric_handler.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';

import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const route = 'sign_in_screen';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen>
    with AppLogger, TickerProviderStateMixin {
  final TextEditingController _inputController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();
  final _passwordFocusNode = FocusNode();
  bool _biometricEnabled = false;
  String? _passwordError;
  bool _obscure = true;

  String? _emailError;

  late AuthenticationBloc _authBloc;

  // bool hasBoarded = app<AppPreferences>().hasBoarded;

  @override
  void initState() {
    super.initState();
    // hasBoarded = app<AppPreferences>().hasBoarded;
    _biometricEnabled = app<AppPreferences>().biometricsEnabled;
    _authBloc = context.read<AuthenticationBloc>();
  }

  _closeKeyboard() {
    setState(() => FocusScope.of(context).unfocus());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      bottomNavigationBar: _biometricEnabled
          ? Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: CupertinoButton(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Platform.isIOS
                        ? SvgPicture.asset(SvgAssets.faceId,
                            width: 19, height: 19)
                        : SvgPicture.asset(SvgAssets.fingerprintBlue),
                    SizedBox(width: 10),
                    AppText(
                      "Face ID or Fingerprint",
                      weight: FontWeight.w500,
                      size: 14,
                    ),
                  ],
                ),
                onPressed: _biometricSignIn,
                padding: EdgeInsets.symmetric(horizontal: 16.0),
              ),
            )
          : SizedBox.shrink(),
      body: GestureDetector(
        onTap: () => _closeKeyboard(),
        child: BlocConsumer<AuthenticationBloc, AuthenticationState>(
          listener: (context, state) {
            if (state is Authenticating) {
              MyApp.of(context)?.showLoaderOverlay("Signing in...");
            }
            if (state is SignInSuccessful) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<AppNavigator>().pushReplacementNamed(DashboardHome.route);
            }
            if (state is AuthenticationError) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<MessageService>().showError(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                Stack(
                  children: [
                    Container(
                      color: kPrimaryColor2,
                      height: 249,
                      child: Column(
                        children: [
                          Center(
                            child: Column(
                              children: [
                                SizedBox(height: 60),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(right: 24.0),
                                      child: Text.rich(
                                        TextSpan(
                                            text: "Sign up",
                                            style: TextStyle(
                                                color: kWhite,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                fontFamily: "Rethink Sans",
                                                decoration:
                                                    TextDecoration.underline,
                                                decorationColor: kWhite),
                                            recognizer: TapGestureRecognizer()
                                              ..onTap = () {
                                                HapticFeedback.mediumImpact();
                                                app<AppNavigator>().pushNamed(
                                                    SignUpScreen.route);
                                              }),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 60),
                                Image.asset(
                                  ImageAssets.idWhite,
                                  width: 120,
                                  height: 25,
                                ),
                                SizedBox(height: 20),
                                AppText(
                                  "Login to your account",
                                  color: kWhite,
                                  size: 15,
                                  weight: FontWeight.w600,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    Positioned(
                      top: 130,
                      left: 0,
                      child: SvgPicture.asset(
                        SvgAssets.residenceCardIcon,
                        color: kWhite,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      InputGroup(
                        controller: _inputController,
                        label: "Email Address",
                        hint: "Enter your email adddress",
                        error: _emailError,
                        type: TextInputType.emailAddress,
                        action: TextInputAction.next,
                        onFieldSubmitted: (_) => FocusScope.of(context)
                            .requestFocus(_passwordFocusNode),
                        onChange: (str) => _clearError(),
                      ),
                      SizedBox(height: 5),
                      Padding(
                        padding: EdgeInsets.only(bottom: 14.0),
                        child: AppText("Password",
                            size: 16, weight: FontWeight.w600),
                      ),
                      AppTextField(
                        controller: _passwordController,
                        hint: "Enter your password",
                        obscure: _obscure,
                        focusNode: _passwordFocusNode,
                        hasError: _passwordError != null,
                        inputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _didTapSignIn(),
                        onChange: (str) => _clearError(),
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
                      SizedBox(height: 25),
                      AppButton.elevated(
                        text: "Sign In",
                        disabled: _inputController.text.isEmpty ||
                            _passwordController.text.isEmpty,
                        onTap: _didTapSignIn,
                        // backgroundColor: kPrimaryColor2,
                      ),
                      SizedBox(height: 45),
                      AppButton.flat(
                        text: "Forgot Password?",
                        foregroundColor: kPrimaryColor2,
                        onTap: () => app<AppNavigator>()
                            .pushNamed(ForgetPasswordScreen.route),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _clearError() {
    setState(() {
      _emailError = null;
      _passwordError = null;
    });
  }

  void _didTapSignIn() {
    FocusScope.of(context).unfocus();
    final email = _inputController.text.toLowerCase().trim();
    final password = _passwordController.text.trim();

    if (password.isEmpty) {
      setState(() => _passwordError = "Password is required");
    }

    if (email.isEmpty) {
      setState(() => _emailError = "Email is required");
    }
    if (!email.isValidEmail) {
      setState(() => _emailError = "Invalid email address");
    }

    if (_emailError != null) {
      return;
    }

    _authBloc.add(SignIn(password: password, email: email));
  }

  Future<void> _biometricSignIn() async {
    app<AppPreferences>().biometricsEnabled = true;
    HapticFeedback.mediumImpact();
    final authenticated = await _biometricHandler.authenticate();
    if (authenticated && mounted) {
      _authBloc.add(SignInWithBiometric());
    }
  }

  final BiometricHandler _biometricHandler = BiometricHandler();
}
