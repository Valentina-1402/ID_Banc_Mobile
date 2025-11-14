// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';

enum VerificationOption { nin, bvn }

extension VerificationOptionExt on VerificationOption {
  String get string {
    return switch (this) {
      VerificationOption.nin => "NIN",
      VerificationOption.bvn => "BVN"
    };
  }

  String get asset {
    return switch (this) {
      VerificationOption.nin => SvgAssets.nin,
      VerificationOption.bvn => SvgAssets.bvn,
    };
  }
}

class AccountVerificationSelect extends StatefulWidget {
  const AccountVerificationSelect({super.key, required this.onNextTapped});

  final VoidCallback onNextTapped;

  @override
  State<AccountVerificationSelect> createState() =>
      _AccountVerificationSelectState();
}

class _AccountVerificationSelectState extends State<AccountVerificationSelect> {
  VerificationOption? _verificationOption;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: ListView.builder(
              padding: EdgeInsets.only(bottom: 16),
              itemCount: VerificationOption.values.length,
              itemBuilder: (context, index) {
                final option = VerificationOption.values[index];
                return GestureDetector(
                  onTap: () => {
                    HapticFeedback.lightImpact(),
                    setState(() => _verificationOption = option)
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        border: Border(bottom: BorderSide(color: kStrokeColor))),
                    child: AbsorbPointer(
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(vertical: 8),
                        title: Row(
                          children: [
                            CircularContainer(
                              asset: option.asset,
                              assetSize: 16,
                              color: _verificationOption == null ? kCircleGreyColor : kCircleColor,
                              size: 64,
                            ),
                            AppText(option.string,
                                size: 15, weight: FontWeight.w600),
                          ],
                        ),
                        trailing: Radio<VerificationOption>(
                          groupValue: _verificationOption,
                          value: option,
                          activeColor: kVerificationColor,
                          onChanged: (value) =>
                              setState(() => _verificationOption = value),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 32),
            child: AppButton.elevated(
              onTap: widget.onNextTapped,
              disabled: _verificationOption == null,
              text: "Continue",
            ),
          ),
        ],
      ),
    );
  }
}
