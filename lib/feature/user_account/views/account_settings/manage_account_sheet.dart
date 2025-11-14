// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/user_account/views/widgets/manager_account_types.dart';

class ManageAccountSheet extends StatefulWidget {
  const ManageAccountSheet({super.key});

  @override
  State<ManageAccountSheet> createState() => _ManageAccountSheetState();
}

class _ManageAccountSheetState extends State<ManageAccountSheet> {
  late List<ManageAccountModel> recentItems;

  @override
  void initState() {
    super.initState();
    recentItems = [
      ManageAccountModel(
          title: "Reset Password",
          color: kVerificationColor,
          onTap: _showResetPasswordSheet,
          svgAsset: SvgAssets.padlock),
      ManageAccountModel(
          title: "Delete My Account",
          color: kDeleteColor,
          onTap: _showDeleteAccountSheet,
          svgAsset: SvgAssets.delete),
    ];
  }

  // final List<ManageAccountModel> recentItems = [
  //   ManageAccountModel(
  //       title: "Reset Password",
  //       color: kVerificationColor,
  //       onTap: () {},
  //       svgAsset: SvgAssets.padlock),
  //   ManageAccountModel(
  //       title: "Delete My Account",
  //       color: kDeleteColor,
  //       onTap: () {},
  //       svgAsset: SvgAssets.delete),
  // ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => app<AppNavigator>().pop(),
                child: Row(
                  children: [
                    Icon(
                      Icons.chevron_left_sharp,
                      size: 30,
                      color: kBackButtonColor,
                      semanticLabel: "Back button",
                    ),
                    AppText(
                      "Back",
                      color: kBackButtonColor,
                      size: 15,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              AppText("Manage Account", size: 15, weight: FontWeight.w600),
              SizedBox(width: 20, height: 20),
            ],
          ),
          SizedBox(height: 35),
          _personalInfo,
          SizedBox(height: 10),
          ManageAccountTypes(items: recentItems),
        ],
      ),
    );
  }

  Widget get _personalInfo {
    final fullName = app<AuthPreferences>().fullName;
    final email = app<AuthPreferences>().emailAddress;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          // height: 140,
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
          decoration: BoxDecoration(
            color: kWhite,
            boxShadow: _shadow,
            border: Border.all(color: kBorderColor, width: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: "Full name ",
                  style: TextStyle(
                    color: kContrastColor,
                    fontFamily: 'Rethink Sans',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                  children: [
                    TextSpan(
                      text: "(As found on ID document)",
                      style: TextStyle(
                        color: kDarkGreyTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2),
              AppText(
                fullName,
                size: 14,
                weight: FontWeight.w500,
                color: kDarkGreyTextColor,
              ),
              Divider(thickness: 0.5, color: kBorderColor),
              SizedBox(height: 2),
              AppText(
                "Email Address",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              AppText(
                email,
                size: 14,
                weight: FontWeight.w500,
                color: kDarkGreyTextColor,
              ),
              SizedBox(height: 2),
              Divider(thickness: 0.5, color: kBorderColor),
              SizedBox(height: 2),
              AppText(
                "Phone Number",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              AppText(
                "-",
                size: 14,
                weight: FontWeight.w500,
                color: kDarkGreyTextColor,
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<BoxShadow> get _shadow {
    return [
      BoxShadow(
        color: kStrokeBorderColor,
        blurRadius: 16.0,
        offset: Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }

  _showDeleteAccountSheet() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return DeleteAccountSheet();
      },
    );
  }

  _showResetPasswordSheet() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return ResetPasswordSheet();
      },
    );
  }
}

class ResetPasswordSheet extends StatefulWidget {
  const ResetPasswordSheet({super.key});

  @override
  State<ResetPasswordSheet> createState() => _ResetPasswordSheetState();
}

class _ResetPasswordSheetState extends State<ResetPasswordSheet> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();

  bool _isStrongPassword = false;
  bool _obscure = true;

  bool _obscureOld = true;

  final _newPasswordFocus = FocusNode();

  String? _passwordError;
  String? _oldPasswordError;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          if (state is Authenticating) {
            MyApp.of(context)
                ?.showLoaderOverlay("Storing your new password...");
          }
          if (state is PasswordResetSuccessful) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<MessageService>()
                .showSuccessMsg(context, "Password reset successful!");
          }
          if (state is AuthenticationError) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<MessageService>().showError(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     GestureDetector(
                    //       onTap: () => app<AppNavigator>().pop(),
                    //       child: Row(
                    //         children: [
                    //           Icon(
                    //             Icons.chevron_left_sharp,
                    //             size: 30,
                    //             color: kBackButtonColor,
                    //             semanticLabel: "Back button",
                    //           ),
                    //           AppText(
                    //             "Back",
                    //             color: kBackButtonColor,
                    //             size: 15,
                    //             weight: FontWeight.w600,
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //     AppText("Reset Password",
                    //         size: 15, weight: FontWeight.w600),
                    //     SizedBox(width: 20, height: 20),
                    //   ],
                    // ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: IconButton(
                            onPressed: () => app<AppNavigator>().pop(),
                            padding: EdgeInsets.zero,
                            icon: Icon(CupertinoIcons.chevron_down,
                                size: 22, color: kDarkGreyColor),
                          ),
                        ),
                        AppText("Reset Password",
                            size: 15, weight: FontWeight.w600),
                        SizedBox(width: 20, height: 20),
                      ],
                    ),
                    // Spacer(),
                    SizedBox(height: 20),
                    CircularContainer(
                      asset: SvgAssets.padlock,
                      assetSize: 25,
                      color: kVerificationColor,
                      size: 56,
                    ),
                    SizedBox(height: 20),
                    HeadingText(
                      "Reset Password",
                      align: TextAlign.center,
                    ),
                    SizedBox(height: 25),
                    Padding(
                      padding: EdgeInsets.only(bottom: 14.0),
                      child: AppText("Current password",
                          size: 16, weight: FontWeight.w600),
                    ),
                    AppTextField(
                      controller: _oldPasswordController,
                      hint: "Enter current password",
                      obscure: _obscureOld,
                      hasError: _oldPasswordError != null,
                      inputAction: TextInputAction.next,
                      onFieldSubmitted: (_) => FocusScope.of(context)
                          .requestFocus(_newPasswordFocus),
                      onChange: (str) => (),
                      suffix: GestureDetector(
                        onTap: () => setState(() => _obscureOld = !_obscureOld),
                        child: SizedBox(
                          width: 72,
                          child: Center(
                            child: AppText(
                              _obscureOld ? "Show" : "Hide",
                              size: 14,
                              weight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 25),
                    Divider(thickness: 1, color: kBorderColor),
                    SizedBox(height: 25),
                    Padding(
                      padding: EdgeInsets.only(bottom: 14.0),
                      child: AppText("New password",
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
                    SizedBox(height: 45),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: AppButton.elevated(
                        text: "Save New Password",
                        onTap: _didTapSecureAccount,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  _didTapSecureAccount() {
    final oldPassword = _oldPasswordController.text.trim();
    final newPassword = _newPasswordController.text.trim();
    final email = app<AuthPreferences>().emailAddress;

    setState(() {
      _oldPasswordError =
          oldPassword.isEmpty ? "Current Password is required" : null;
      _passwordError = newPassword.isEmpty ? "New Password is required" : null;
    });

    if (_oldPasswordError != null || _passwordError != null) {
      return;
    }

    final authBloc = context.read<AuthenticationBloc>();
    authBloc.add(ConfirmAndSetNewPassword(
        email: email, oldPassword: oldPassword, newPassword: newPassword));
  }
}

class DeleteAccountSheet extends StatefulWidget {
  const DeleteAccountSheet({super.key});

  @override
  State<DeleteAccountSheet> createState() => _DeleteAccountSheetState();
}

class _DeleteAccountSheetState extends State<DeleteAccountSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => app<AppNavigator>().pop(),
                      child: Row(
                        children: [
                          Icon(
                            Icons.chevron_left_sharp,
                            size: 30,
                            color: kBackButtonColor,
                            semanticLabel: "Back button",
                          ),
                          AppText(
                            "Back",
                            color: kBackButtonColor,
                            size: 15,
                            weight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    AppText("Delete Account",
                        size: 15, weight: FontWeight.w600),
                    SizedBox(width: 20, height: 20),
                  ],
                ),
                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularContainer(
                      asset: SvgAssets.delete,
                      assetSize: 28,
                      color: kDeleteColor,
                      size: 64,
                    ),
                    SizedBox(height: 20),
                    HeadingText(
                      "Are you sure you want to delete your account?",
                      align: TextAlign.center,
                    ),
                    SizedBox(height: 5),
                    AppText(
                      "All your saved data and account will be permanently deleted once you confirm this action theres no going back.",
                      align: TextAlign.center,
                      color: kDarkGreyTextColor,
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: AppButton.elevated(
                    text: "Delete My Account",
                    onTap: _showSuccessAccountDeleteSheet,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _showSuccessAccountDeleteSheet() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return SuccessAccountDeleteSheet();
      },
    );
  }
}

class SuccessAccountDeleteSheet extends StatefulWidget {
  const SuccessAccountDeleteSheet({super.key});

  @override
  State<SuccessAccountDeleteSheet> createState() =>
      _SuccessAccountDeleteSheetState();
}

class _SuccessAccountDeleteSheetState extends State<SuccessAccountDeleteSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                Spacer(),
                CircularContainer(
                  asset: SvgAssets.check,
                  assetSize: 20,
                  color: kCircleColor,
                  size: 64,
                ),
                SizedBox(height: 20),
                HeadingText(
                  "Your account has been deleted!",
                  align: TextAlign.center,
                ),
                SizedBox(height: 5),
                AppText(
                  "We’re sad to see you go :(",
                  align: TextAlign.center,
                  color: kDarkGreyTextColor,
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: AppButton.elevated(
                    text: "Close App",
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
