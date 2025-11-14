// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/authentication/data/model/bvn_verification_option.dart';

class OptionItem extends StatefulWidget {
  const OptionItem({
    super.key,
    required this.asset,
    required this.heading,
    required this.subtitle,
    required this.onTap,
    required this.option,
  });

  final String asset;
  final String heading;
  final String subtitle;

  final ValueSetter<Method> onTap; // Change the type to Method
  final Method option; // The selected option

  @override
  State<OptionItem> createState() => _OptionItemState();
}

class _OptionItemState extends State<OptionItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onTap(widget.option),
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.hardEdge,
        margin: EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
            border: Border.all(color: kStrokeColor2, width: 1),
            boxShadow: _shadow,
            borderRadius: BorderRadius.circular(16),
            color: kWhite),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircularContainer(
                      asset: widget.asset,
                      assetSize: 20,
                      color: kCircleAssetColor,
                      size: 48,
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 16, bottom: 8),
                      child: AppText(widget.heading,
                          size: 15, weight: FontWeight.w700),
                    ),
                    AppText(widget.subtitle, size: 14)
                  ],
                ),
              ),
              Icon(Icons.chevron_right_sharp, color: kDarkGreyColor),
            ],
          ),
        ),
      ),
    );
  }

  List<BoxShadow> get _shadow {
    return [
      BoxShadow(
        color: kStrokeBorderColor2,
        blurRadius: 40.0,
        offset: Offset(0, 0),
        spreadRadius: 0,
      ),
    ];
  }
}
