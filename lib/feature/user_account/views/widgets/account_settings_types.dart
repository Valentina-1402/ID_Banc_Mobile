// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';

class AccountSettingsTypes extends StatefulWidget {
  const AccountSettingsTypes({
    super.key,
    required this.items,
  });

  final List<AccountSettiingsModel> items;

  @override
  State<AccountSettingsTypes> createState() => _AccountSettingsTypesState();
}

class _AccountSettingsTypesState extends State<AccountSettingsTypes> {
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
      separatorBuilder: (context, index) =>
          Divider(thickness: 0.5, color: kBorderColor),
      itemBuilder: (context, index) {
        final item = widget.items[index];
        return InkWell(
          onTap: () {
            item.onTap();
          },
          child: ListTile(
            leading: SvgPicture.asset(
              item.svgAsset,
              width: 20,
              height: 20,
            ),
            title: AppText(item.title,
                size: 16, weight: FontWeight.w600, color: kContrastColor),
            horizontalTitleGap: 10,
            trailing: Icon(CupertinoIcons.chevron_right,
                size: 16, color: kContrastColor),
            // onTap: () => _onTileTapped(item),
            contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 8),
          ),
        );
      },
    );
  }
}

class AccountSettiingsModel {
  String svgAsset;
  String title;
  VoidCallback onTap;
  bool isSelected;

  AccountSettiingsModel({
    required this.svgAsset,
    required this.title,
    required this.onTap,
    this.isSelected = false,
  });
}
