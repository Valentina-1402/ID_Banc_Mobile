// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/forget_password_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_in.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_activate_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_email_screen.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_password_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const route = 'sign_up_screen';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();

  final _lastNameFocus = FocusNode();

  String? _firstNameError;
  String? _lastNameError;

  late AuthenticationBloc _authBloc;

  bool hasBoarded = app<AppPreferences>().hasBoarded;

  @override
  void initState() {
    _authBloc = context.read<AuthenticationBloc>();

    super.initState();
  }

  _closeKeyboard() {
    setState(() => FocusScope.of(context).unfocus());
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(
        hasLeading: hasBoarded ? false : true,
        action: [
          Padding(
            padding: const EdgeInsets.only(right: 24.0),
            child: Text.rich(
              TextSpan(
                  text: "Reset Password",
                  style: TextStyle(
                    color: kDarkGreyTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: "Rethink Sans",
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      HapticFeedback.mediumImpact();
                      app<AppNavigator>().pushNamed(ForgetPasswordScreen.route);
                    }),
            ),
          )
        ],
      ),
      backgroundColor: kWhite,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 40.0),
        child: Text.rich(
          TextSpan(
            text: "Already have an ID Banc account? ",
            style: TextStyle(
              color: kDarkGreyTextColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              fontFamily: "Rethink Sans",
            ),
            children: [
              TextSpan(
                  text: "Sign In",
                  style: TextStyle(
                    color: kDarkGreyTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      HapticFeedback.mediumImpact();
                      app<AppNavigator>().pushNamed(SignInScreen.route);
                    }),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
      body: GestureDetector(
        onTap: () => _closeKeyboard(),
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            height: size.height,
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeadingText(
                  "Create an ID Banc account",
                  // align: TextAlign.start,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 5, bottom: 40),
                  child: AppText(
                    "Safely store and access your identities anytime, anywhere!",
                    color: kDarkGreyTextColor,
                    align: TextAlign.start,
                  ),
                ),
                InputGroup(
                  controller: _firstNameController,
                  label: "First Name",
                  hint: "Enter your first name",
                  error: _firstNameError,
                  type: TextInputType.name,
                  action: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_lastNameFocus),
                  onChange: (str) => _clearError(),
                ),
                SizedBox(height: 17),
                InputGroup(
                  controller: _lastNameController,
                  label: "Last Name",
                  hint: "Enter your last name",
                  error: _lastNameError,
                  type: TextInputType.name,
                  action: TextInputAction.done,
                  onFieldSubmitted: (_) => _didTapContinue(),
                  onChange: (str) => _clearError(),
                ),
                SizedBox(height: 10),
                AppButton.elevated(
                  text: "Continue",
                  disabled: _firstNameController.text.isEmpty ||
                      _lastNameController.text.isEmpty,
                  onTap: _didTapContinue,
                ),
                SizedBox(height: 25),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Divider(color: kBorderColor)),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: AppText(
                            "Or, activate your ID Banc account",
                            weight: FontWeight.w600,
                            color: kContrastColor,
                          ),
                        ),
                        Expanded(child: Divider(color: kBorderColor)),
                      ],
                    ),
                    SizedBox(height: 25),
                    AppButton.outlined(
                        text: "Activate Account",
                        weight: FontWeight.w700,
                        fontSize: 16,
                        // icon: ,
                        onTap: () {
                          app<AppNavigator>()
                              .pushNamed(AccountActivatescreen.route);
                        })
                  ],
                ),
                Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _clearError() {
    setState(() {
      _firstNameError = null;
      _lastNameError = null;
    });
  }

  void _didTapContinue() {
    FocusScope.of(context).unfocus();
    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();

    setState(() {
      _firstNameError = firstName.isEmpty ? "First name is required" : null;
      _lastNameError = lastName.isEmpty ? "Last name is required" : null;
    });

    if (_firstNameError != null || _lastNameError != null) {
      return;
    }

    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(SaveNameInfo(firstName, lastName));
    app<AppNavigator>().pushNamed(AccountEmailScreen.route);
  }
}
