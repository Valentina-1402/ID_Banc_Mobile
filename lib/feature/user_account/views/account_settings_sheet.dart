// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/user_account/views/account_settings/manage_account_sheet.dart';
import 'package:id_banc_mobile/feature/user_account/views/account_settings/notification_sheet.dart';
import 'package:id_banc_mobile/feature/user_account/views/widgets/account_settings_types.dart';

class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen({super.key});

  @override
  State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
  late List<AccountSettiingsModel> items;

  @override
  void initState() {
    super.initState();
    items = [
      AccountSettiingsModel(
        svgAsset: SvgAssets.notificationIcon,
        onTap: _showNotificationSheet,
        title: "Notifications",
      ),
      AccountSettiingsModel(
        svgAsset: SvgAssets.accountIcon,
        onTap: _showManageAccountSheet,
        title: "Manage Account",
      ),
      AccountSettiingsModel(
        svgAsset: SvgAssets.privacyIcon,
        onTap: () {},
        title: "Privacy Policy",
      ),
      AccountSettiingsModel(
        svgAsset: SvgAssets.termsOfUseIcon,
        onTap: () {},
        title: "Terms of Use",
      ),
      AccountSettiingsModel(
        svgAsset: SvgAssets.contactUsIcon,
        onTap: () {},
        title: "Contact Us",
      ),
      AccountSettiingsModel(
        svgAsset: SvgAssets.logoutIcon,
        onTap: () {},
        title: "Log Out",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      // padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(
                top: 24.0, right: 24, left: 24, bottom: 8),
            child: Row(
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
                AppText("Settings", size: 15, weight: FontWeight.w600),
                SizedBox(width: 20, height: 20),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 14.0, right: 14.0),
            child: AccountSettingsTypes(items: items),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 14.0, right: 14.0),
            child: Divider(thickness: 0.5, color: kBorderColor),
          ),
        ],
      ),
    );
  }

  _showNotificationSheet() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return NotificationSheet();
      },
    );
  }

  _showManageAccountSheet() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return ManageAccountSheet();
      },
    );
  }
}
