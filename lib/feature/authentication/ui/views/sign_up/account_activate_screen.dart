// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/authentication/ui/views/sign_up/account_verify_account_screen.dart';

import '../../../../../core/core.dart';

class AccountActivatescreen extends StatefulWidget {
  const AccountActivatescreen({super.key});

  static const route = 'account_activate_screen';

  @override
  State<AccountActivatescreen> createState() => _AccountActivatescreenState();
}

class _AccountActivatescreenState extends State<AccountActivatescreen> {
  final TextEditingController _emailAddresscontroller = TextEditingController();

  String? _emailError;

  late AuthenticationBloc _authBloc;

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
      resizeToAvoidBottomInset: false,
      backgroundColor: kWhite,
      body: GestureDetector(
        onTap: () => _closeKeyboard(),
        child: BlocConsumer<AuthenticationBloc, AuthenticationState>(
          listener: (context, state) {
            if (state is Authenticating) {
              MyApp.of(context)?.showLoaderOverlay("Sending account otp...");
            }
            if (state is OtpSentSuccessfully) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<AppNavigator>().pushReplacementNamed(
                AccountVerifyAccountScreen.route,
                arguments: {
                  'email': _emailAddresscontroller.text.trim(),
                  'otpId': state.otpIdentifier?.data.id
                },
              );
            }
            if (state is AuthenticationError) {
              MyApp.of(context)?.hideLoaderOverLay();
              app<MessageService>().showError(context, state.errorMessage);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Container(
                width: double.infinity,
                height: size.height,
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeadingText("Activate your ID Banc account"),
                    Padding(
                      padding: EdgeInsets.only(top: 5, bottom: 40),
                      child: AppText(
                        "Activate your ID Banc account to safely store and access your identities anytime, anywhere!",
                        color: kDarkGreyTextColor,
                        align: TextAlign.start,
                      ),
                    ),
                    InputGroup(
                      controller: _emailAddresscontroller,
                      label: "Email Address",
                      hint: "Enter your email address",
                      error: _emailError,
                      type: TextInputType.emailAddress,
                      action: TextInputAction.next,
                      onFieldSubmitted: (_) => _didTapContinue(),
                      onChange: (str) => _clearError(),
                    ),
                    // SizedBox(height: 17),
                    SizedBox(height: 25),
                    AppButton.elevated(
                      text: "Continue",
                      disabled: _emailAddresscontroller.text.isEmpty,
                      onTap: _didTapContinue,
                      backgroundColor: kPrimaryColor2,
                    ),
                    SizedBox(height: 25),
                    Spacer(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _clearError() {
    setState(() => _emailError = null);
  }

  void _didTapContinue() {
    final email = _emailAddresscontroller.text.trim();

    if (!email.isValidEmail) {
      setState(() => _emailError = "Invalid email address");
    }

    if (_emailError != null) {
      return;
    }

    _authBloc.add(ActivateAccount(email));
  }
}
