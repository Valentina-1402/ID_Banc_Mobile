// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';

class EmployeeCardTypes extends StatefulWidget {
  const EmployeeCardTypes({
    super.key,
    required this.items,
  });

  final List<EmployeeCardModel> items;

  @override
  State<EmployeeCardTypes> createState() => _EmployeeCardTypesState();
}

class _EmployeeCardTypesState extends State<EmployeeCardTypes> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: double.infinity,
      // padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.75),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: widget.items.length,
        padding: EdgeInsets.zero,
        separatorBuilder: (context, index) =>
            Divider(thickness: 0.5, color: kBorderColor, indent: 10),
        itemBuilder: (context, index) {
          final item = widget.items[index];
          return GestureDetector(
            onTap: () {
              item.onTap();
            },
            child: ListTile(
              leading: Image.asset(
                item.imgAsset,
                width: 59.6,
                height: 40,
              ),
              title: AppText(item.title,
                  size: 15, weight: FontWeight.w700, color: kContrastColor),
              subtitle: AppText(item.subtitle,
                  size: 13,
                  weight: FontWeight.w400,
                  color: kLightGreyTextColor),
              horizontalTitleGap: 20,
              trailing: Icon(CupertinoIcons.chevron_right,
                  size: 16, color: kContrastColor),
              // onTap: () => _onTileTapped(item),
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 18),
            ),
          );
        },
      ),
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

class EmployeeCardModel {
  String imgAsset;
  String title;
  String subtitle;

  VoidCallback onTap;
  bool isSelected;

  EmployeeCardModel({
    required this.imgAsset,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isSelected = false,
  });
}
