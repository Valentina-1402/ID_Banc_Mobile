// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_password_screen.dart';

class AccountEmailScreen extends StatefulWidget {
  const AccountEmailScreen({super.key});

  static const route = 'account_email_screen';

  @override
  State<AccountEmailScreen> createState() => _AccountEmailScreenState();
}

class _AccountEmailScreenState extends State<AccountEmailScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  final _phoneNumberFocus = FocusNode();

  String? _emailError;
  String? _phoneNumberError;

  late AuthenticationBloc _authBloc;

  @override
  void initState() {
    _authBloc = context.read<AuthenticationBloc>();
    _addressController.text = "Nigeria";

    super.initState();
  }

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
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            height: size.height,
            padding: EdgeInsets.all(24),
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
                  controller: _emailController,
                  label: "Email Address",
                  hint: "Enter your email address",
                  error: _emailError,
                  type: TextInputType.emailAddress,
                  action: TextInputAction.next,
                  onFieldSubmitted: (_) =>
                      FocusScope.of(context).requestFocus(_phoneNumberFocus),
                  onChange: (str) => _clearError(),
                ),
                SizedBox(height: 17),
                GestureDetector(
                  onTap: () {},
                  child: AbsorbPointer(
                    absorbing: true,
                    child: InputGroup(
                      controller: _addressController,
                      label: "Where do you live?",
                      hint: "Nigeria",
                      prefix: _nigeriaFlag,
                      suffix: _chevronDownArrow,
                    ),
                  ),
                ),
                SizedBox(height: 17),
                InputGroup(
                  controller: _phoneNumberController,
                  label: "Phone Number",
                  hint: "e.g. 09078072960",
                  error: _phoneNumberError,
                  type: TextInputType.number,
                  action: TextInputAction.done,
                  onFieldSubmitted: (_) => _didTapContinue(),
                  onChange: (str) => _clearError(),
                ),
                SizedBox(height: 30),
                AppButton.elevated(
                  text: "Continue",
                  disabled: _emailController.text.isEmpty ||
                      _phoneNumberController.text.isEmpty,
                  onTap: _didTapContinue,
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
      _emailError = null;
      _phoneNumberError = null;
    });
  }

  Widget get _nigeriaFlag {
    return SizedBox(
      width: 28,
      child: Center(child: SvgPicture.asset(SvgAssets.nigeriaFLag)),
    );
  }

  Widget get _chevronDownArrow {
    return SizedBox(
      width: 28,
      child: Center(child: Icon(CupertinoIcons.chevron_down, size: 16)),
    );
  }

  void _didTapContinue() {
    FocusScope.of(context).unfocus();
    final emailAddress = _emailController.text.trim();
    final phoneNumber = _phoneNumberController.text.trim();

    setState(() {
      _emailError = emailAddress.isEmpty ? "Email address is required" : null;
      _phoneNumberError =
          phoneNumber.isEmpty ? "Phone number is required" : null;
    });

    if (!emailAddress.isValidEmail) {
      setState(() => _emailError = "Invalid email format");
    }

    if (_emailError != null || _phoneNumberError != null) {
      return;
    }

    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(SaveEmailAndPhone(emailAddress, phoneNumber));
    app<AppNavigator>().pushNamed(AccountPasswordScreen.route);
  }
}
