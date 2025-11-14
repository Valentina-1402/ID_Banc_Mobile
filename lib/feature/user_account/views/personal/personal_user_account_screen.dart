// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/models/auth_request.dart';
import 'package:id_banc_mobile/feature/authentication/domain/auth_handler.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_event.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/enter_pin_widget.dart';
import 'package:id_banc_mobile/feature/user_account/views/account_settings/manage_account_sheet.dart';
import 'package:id_banc_mobile/feature/user_account/views/widgets/manager_account_types.dart';

class PersonalUserAccountScreen extends StatefulWidget {
  const PersonalUserAccountScreen({super.key});

  @override
  State<PersonalUserAccountScreen> createState() =>
      _PersonalUserAccountScreenState();
}

class _PersonalUserAccountScreenState extends State<PersonalUserAccountScreen> {
  late IdBloc _idBloc;
  late HomeBloc _homeBloc;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<IdBloc, IdState>(listener: (context, state) {
      if (state is SedingOtpPinCode) {
        MyApp.of(context)?.showLoaderOverlay("Sending user pin otp...");
      }
      if (state is CodeSentSuccessfully) {
        MyApp.of(context)?.hideLoaderOverLay();
        showModalBottomSheet(
          context: context,
          elevation: 10,
          isScrollControlled: true,
          builder: (context) {
            return EnterPinSheet(
              title: "Enter OTP",
              length: 6,
              subtitle:
                  "Enter the 6-digit otp pin setup code sent to your ID Banc email.",
              onDigitsEntered: (String? pin) {
                showModalBottomSheet(
                  context: context,
                  elevation: 10,
                  isScrollControlled: true,
                  builder: (context) {
                    return EnterPinSheet(
                        title: "Create PIN",
                        length: 4,
                        subtitle:
                            "Set 4-digit PIN code to secure all your future payments & transactions.",
                        onDigitsEntered: (String? pin1) {
                          showModalBottomSheet(
                            context: context,
                            elevation: 10,
                            isScrollControlled: true,
                            builder: (context) {
                              return EnterPinSheet(
                                  title: "Confirm PIN",
                                  length: 4,
                                  subtitle: "Enter the PIN you just created.",
                                  onDigitsEntered: (String? pin2) {
                                    if (pin1 == pin2) {
                                      final setUserPinReq = SetUserPinReq(
                                        otpCode: pin,
                                        otpIdentifier:
                                            state.otpPinSetRes!.data!.id,
                                        pin: pin2,
                                        cardId:
                                            state.otpPinSetRes!.data!.cardId,
                                      );
                                      _idBloc.add(
                                        SetUserPin(setUserPinReq),
                                      );
                                    } else {
                                      app<MessageService>().showError(context,
                                          "Pin doesn't match! Please try again");
                                    }
                                  });
                            },
                          );
                        });
                  },
                );
              },
            );
          },
        );
      }

      if (state is SettingUserPin) {
        MyApp.of(context)?.showLoaderOverlay("Setting user pin...");
      }

      if (state is UserPinSetSuccessfully) {
        MyApp.of(context)?.hideLoaderOverLay();
        app<MessageService>()
            .showSuccessMsg(context, "User Pin Set Successfully!");
        waitAndExec(duration: Duration(seconds: 2), () {
          app<AppNavigator>().popUntilNamed(DashboardHome.route);
          waitAndExec(duration: Duration(seconds: 1), () {
            _homeBloc.add(FetchAvailableCustomerIds());
          });
        });
      }

      if (state is SetUserPinError) {
        MyApp.of(context)?.hideLoaderOverLay();
        app<MessageService>().showError(context, state.errMsg);
      }

      if (state is OtpError) {
        MyApp.of(context)?.hideLoaderOverLay();
        app<MessageService>().showError(context, state.errMsg);
      }
    }, builder: (context, state) {
      return SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 35),
            _personalInfo,
            SizedBox(height: 35),
            _settings
          ],
        ),
      );
    });
  }

  bool hasVerifiedNin = app<AppPreferences>().hasVerifiedNin;
  bool hasVerifiedBvn = app<AppPreferences>().hasVerifiedBvn;

  List<ManageAccountModel> recentItems = [];

  @override
  void initState() {
    super.initState();
    _idBloc = context.read<IdBloc>();
    _homeBloc = context.read<HomeBloc>();
    hasVerifiedNin = app<AppPreferences>().hasVerifiedNin;
    // recentItems = [
    //   PersonalUserInfoModel(
    //       title: "Driver’s Licence",
    //       subtitle: "Upload your driver's license",
    //       idVerified: false,
    //       onTap: () {
    //         app<AppNavigator>().pushNamed(
    //           IdVerificationScreen.route,
    //           arguments: {'idType': 'Driver License'},
    //         );
    //       },
    //       svgAsset: SvgAssets.driverLicense),
    //   PersonalUserInfoModel(
    //       title: "International Passport",
    //       subtitle: "Scan your passport",
    //       idVerified: false,
    //       onTap: () {
    //         app<AppNavigator>().pushNamed(
    //           IdVerificationScreen.route,
    //           arguments: {'idType': 'International Passport'},
    //         );
    //       },
    //       svgAsset: SvgAssets.internationPassport),
    //   PersonalUserInfoModel(
    //       title: "NIN",
    //       subtitle: "Enter your NIN ID",
    //       idVerified: hasVerifiedNin ? true : false,
    //       onTap: hasVerifiedNin
    //           ? () {}
    //           : () {
    //               // proceed to verify nin
    //               app<AppNavigator>()
    //                   .pushNamed(AccountNinVerificationScreen.route);
    //             },
    //       svgAsset: SvgAssets.nin),
    //   PersonalUserInfoModel(
    //       title: "BVN",
    //       subtitle: "Enter your BVN ID",
    //       idVerified: hasVerifiedBvn ? true : false,
    //       onTap: hasVerifiedBvn
    //           ? () {}
    //           : () {
    //               // proceed to verify bvn
    //               app<AppNavigator>().pushNamed(AccountBvnScreen.route);
    //             },
    //       svgAsset: SvgAssets.bvn),
    // ];
    recentItems = [
      ManageAccountModel(
          title: "Reset Password",
          color: kVerificationColor,
          onTap: _showResetPasswordSheet,
          svgAsset: SvgAssets.padlock),
      ManageAccountModel(
          title: "Set User Pin",
          color: kVerificationColor,
          onTap: _sendOtp,
          svgAsset: SvgAssets.padlock),
      ManageAccountModel(
        title: "Enable Biometrics Sign In",
        color: kVerificationColor,
        useToggle: true,
        onTap: () => (),
        svgAsset: Platform.isIOS ? SvgAssets.faceID : SvgAssets.fingerprint,
      ),
      ManageAccountModel(
        title: "Sign Out",
        color: kDeleteColor,
        onTap: () => AuthHandler.logOut(context),
        svgAsset: SvgAssets.logout,
      ),
    ];
  }

  // _showCardPinDetails() {
  //   showModalBottomSheet(
  //     context: context,
  //     elevation: 10,
  //     isScrollControlled: true,
  //     builder: (context) {
  //       return EnterPinSheet(
  //           title: "Create PIN",
  //           length: 4,
  //           subtitle:
  //               "Set 4-digit PIN code to secure all your future payments & transactions",
  //           onDigitsEntered: (String? pin) {});
  //     },
  //   );
  // }

  // _showOtpPinInput() {
  //   showModalBottomSheet(
  //     context: context,
  //     elevation: 10,
  //     isScrollControlled: true,
  //     builder: (context) {
  //       return EnterPinSheet(
  //         title: "Enter OTP",
  //         length: 4,
  //         subtitle:
  //             "Enter the 6-digit otp pin setup code sent to your ID Banc email.",
  //         onDigitsEntered: (String? pin) {},
  //       );
  //     },
  //   );
  // }

  void _sendOtp() {
    _idBloc.add(SendPinOtp());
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

  Widget get _personalInfo {
    final fullName = app<AuthPreferences>().fullName;
    final email = app<AuthPreferences>().emailAddress;
    final phone = app<AuthPreferences>().phoneNumber;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Personal Information",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 20),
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
                phone,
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

  // Widget get _verificationIds {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       AppText(
  //         "Verification IDs",
  //         weight: FontWeight.w700,
  //         size: 14,
  //         color: kLightGreyTextColor,
  //       ),
  //       SizedBox(height: 20),
  //       PeronalUserInfoTypes(items: recentItems),
  //     ],
  //   );
  // }

  Widget get _settings {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Account Settings",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 20),
        ManageAccountTypes(items: recentItems),
        // SizedBox(height: 40)
      ],
    );
  }
}
