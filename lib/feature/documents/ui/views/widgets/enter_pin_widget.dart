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
import 'package:id_banc_mobile/core/widgets/pin_widget.dart';

class EnterPinSheet extends StatefulWidget {
  const EnterPinSheet(
      {super.key,
      required this.onDigitsEntered,
      required this.title,
      required this.length,
      this.header,
      this.subtitle});

  final Function(String) onDigitsEntered;
  final String title;
  final String? header;
  final int? length;
  final String? subtitle;

  @override
  State<EnterPinSheet> createState() => _EnterPinSheetState();
}

class _EnterPinSheetState extends State<EnterPinSheet> {
  final TextEditingController _otpCtrl = TextEditingController();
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
                  AppText(widget.header ?? "Secure your account",
                      size: 15, weight: FontWeight.w600),
                  SizedBox(width: 20, height: 20),
                ],
              ),
              SizedBox(height: 40),
              HeadingText(widget.title),
              SizedBox(height: 5),
              AppText(widget.subtitle!),
              SizedBox(height: 45),
              AppPinInputWidget(
                controller: _otpCtrl,
                length: widget.length,
                onCompleted: (otpCode) {
                  widget.onDigitsEntered(otpCode);
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: AppButton.elevated(
            text: "Continue",
            onTap: () {},
          ),
        ),
      ]),
    );
  }
}
