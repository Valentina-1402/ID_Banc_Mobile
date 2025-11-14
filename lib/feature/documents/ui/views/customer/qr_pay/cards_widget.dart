// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';

import '../../../../../../core/core.dart';

class CardWidget extends StatelessWidget {
  const CardWidget({
    super.key,
    required this.customerData,
    required this.isSelected,
  });

  final CustomerData customerData;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isSelected ? null : _shadow,
        border: Border.all(
          color: isSelected ? kDeepBlueColor : kBorderColor,
          width: isSelected ? 2 : 0.5,
        ),
      ),
      child: Row(
        children: [
          CircularContainer(
            asset: SvgAssets.idBanc,
            assetColor: kPrimaryColor2,
            color: kPrimaryColor3,
            assetSize: 17,
            margin: EdgeInsets.only(right: 12),
            size: 48,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HeadingText(
                "N${customerData.walletBalance?.moneyFormat}",
                weight: FontWeight.w700,
                size: 18,
                fontFamily: Platform.isIOS ? "Rethink Sans" : 'Geist',
              ),
              AppText(
                "${customerData.organizationName}'s wallet",
                weight: FontWeight.w400,
                size: 12,
                color: kGreySubColor,
              )
            ],
          ),
          Spacer(),
          Icon(CupertinoIcons.chevron_right, size: 16)
        ],
      ),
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
}
