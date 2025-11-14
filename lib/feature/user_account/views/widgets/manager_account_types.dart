// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/preferences/app_preference.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';

class ManageAccountTypes extends StatefulWidget {
  const ManageAccountTypes({
    super.key,
    required this.items,
  });

  final List<ManageAccountModel> items;

  @override
  State<ManageAccountTypes> createState() => _ManageAccountTypesState();
}

class _ManageAccountTypesState extends State<ManageAccountTypes> {
  final useBiometrics = ValueNotifier(false);

  @override
  void initState() {
    useBiometrics.value = app<AppPreferences>().biometricsEnabled;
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
            margin: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: kWhite,
              border: Border.all(width: 1, color: kBorderColor),
              // boxShadow: _shadow,
            ),
            child: ListTile(
              leading: SvgPicture.asset(item.svgAsset, color: kSecondaryBlack),
              title: AppText(item.title,
                  size: 14, weight: FontWeight.w600, color: kSecondaryBlack),
              horizontalTitleGap: 6,
              trailing: item.useToggle
                  ? ValueListenableBuilder<bool>(
                      valueListenable: useBiometrics,
                      builder: (context, value, child) {
                        return SizedBox(
                          width: 45,
                          height: 30,
                          child: FittedBox(
                            child: CupertinoSwitch(
                              value: value,
                              activeColor: kPrimaryColor2,
                              onChanged: (bool newValue) =>
                                  _toggleOption(newValue),
                            ),
                          ),
                        );
                      },
                    )
                  : Icon(CupertinoIcons.chevron_right,
                      size: 16, color: kContrastColor),
              // onTap: () => _onTileTapped(item),
              contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            ),
          ),
        );
      },
    );
  }

  void _toggleOption(bool value) {
    app<AppPreferences>().biometricsEnabled = value;
    setState(() => useBiometrics.value = value);
  }
}

List<BoxShadow> get _shadow {
  return [
    BoxShadow(
      color: kBoxBgShadowColor,
      blurRadius: 1.5,
      offset: Offset(0, 0),
      spreadRadius: 0,
    ),
  ];
}

class ManageAccountModel {
  String svgAsset;
  String title;
  bool useToggle;
  Color color;
  VoidCallback onTap;
  bool isSelected;

  ManageAccountModel({
    required this.svgAsset,
    required this.title,
    required this.color,
    required this.onTap,
    this.useToggle = false,
    this.isSelected = false,
  });
}
