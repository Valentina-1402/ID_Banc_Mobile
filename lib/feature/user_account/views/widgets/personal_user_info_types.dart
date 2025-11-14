// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';

class PeronalUserInfoTypes extends StatefulWidget {
  const PeronalUserInfoTypes({
    super.key,
    required this.items,
  });

  final List<PersonalUserInfoModel> items;

  @override
  State<PeronalUserInfoTypes> createState() => _PeronalUserInfoTypesState();
}

class _PeronalUserInfoTypesState extends State<PeronalUserInfoTypes> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.items.length,
      padding: EdgeInsets.zero,
      separatorBuilder: (context, index) => Container(),
      itemBuilder: (context, index) {
        final item = widget.items[index];
        return GestureDetector(
          onTap: () {
            item.onTap();
          },
          child: Container(
            width: double.infinity,
            // padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
            margin: EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: kWhite,
              boxShadow: _shadow,
              border: Border.all(color: kBorderColor, width: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircularContainer(
                asset: item.svgAsset,
                assetSize: 16,
                color: item.idVerified ? kCircleColor : kCircleGreyColor,
                size: 40,
              ),
              title: AppText(item.title,
                  size: 15, weight: FontWeight.w700, color: kContrastColor),
              subtitle: item.idVerified
                  ? Row(
                      children: [
                        CircularContainer(
                          asset: SvgAssets.check,
                          assetSize: 4.5,
                          margin: EdgeInsets.only(right: 5),
                          color: kCircleColor,
                          size: 12,
                        ),
                        AppText("Verified", size: 14, color: kVeirifiedColor),
                      ],
                    )
                  : AppText(
                      item.subtitle,
                      size: 14,
                      color: kLightGreyTextColor,
                    ),
              horizontalTitleGap: 3,
              trailing: item.idVerified
                  ? SizedBox.shrink()
                  : Icon(CupertinoIcons.chevron_right,
                      size: 16, color: kContrastColor),

              // onTap: () => _onTileTapped(item),
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            ),
          ),
        );
      },
    );
  }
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

class PersonalUserInfoModel {
  String svgAsset;
  String title;
  String subtitle;
  VoidCallback onTap;
  bool idVerified;

  PersonalUserInfoModel({
    required this.svgAsset,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.idVerified,
  });
}
