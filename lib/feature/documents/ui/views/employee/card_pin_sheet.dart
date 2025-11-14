// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_input.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/input_group.dart';

class CardPinDetailsSheet extends StatefulWidget {
  const CardPinDetailsSheet({super.key});

  @override
  State<CardPinDetailsSheet> createState() => _CardPinDetailsSheetState();
}

class _CardPinDetailsSheetState extends State<CardPinDetailsSheet> {
  final TextEditingController _passwordController = TextEditingController();
  final _passwordFocusNode = FocusNode();

  String? _emailError;
  String? _passwordError;
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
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
              SizedBox(height: 20),
              AppText(
                "View Card Pin",
                size: 24,
                weight: FontWeight.w700,
                // align: TextAlign.center,
              ),
              SizedBox(height: 10),
              AppText(
                "Enter your password to verify that it’s you trying to view your card PIN.",
                color: kDarkGreyTextColor,
                // height: 1.5,
              ),
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.only(bottom: 14.0),
                child: AppText("Password", size: 16, weight: FontWeight.w600),
              ),
              AppTextField(
                controller: _passwordController,
                hint: "Enter your password",
                obscure: _obscure,
                focusNode: _passwordFocusNode,
                hasError: _passwordError != null,
                inputAction: TextInputAction.done,
                onFieldSubmitted: (_) => (),
                // onChange: (str) => _clearError(),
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
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: AppButton.elevated(
                  text: "Reveal Card PIN",
                  onTap: _showPinDetails,
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }

  _showPinDetails() {
    app<AppNavigator>().pop();
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return PinDetailsSheet();
      },
    );
  }
}

class PinDetailsSheet extends StatelessWidget {
  const PinDetailsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: MediaQuery.of(context).size.height * 0.5,
        padding: EdgeInsets.all(20),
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => app<AppNavigator>().pop(),
                        padding: EdgeInsets.zero,
                        icon: Icon(CupertinoIcons.chevron_down,
                            size: 22, color: kDarkGreyColor),
                      ),
                      AppText("View Card PIN",
                          size: 16, weight: FontWeight.w600),
                      SizedBox(width: 20),
                    ],
                  ),
                  SizedBox(height: 40),
                  HeadingText("Your PIN is 1589", size: 28),
                  SizedBox(height: 5),
                  AppText(
                    "If you ever forget your PIN, you can always come back here to confirm.",
                    color: kDarkGreyTextColor,
                    align: TextAlign.center,
                  ),
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: AppButton.elevated(
                      text: "Okay, got it!",
                      onTap: () => app<AppNavigator>().pop(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ));
  }
}
