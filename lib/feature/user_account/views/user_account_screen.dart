// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/user_account/views/account_settings_sheet.dart';
import 'package:id_banc_mobile/feature/user_account/views/business/business_user_account_screen.dart';
import 'package:id_banc_mobile/feature/user_account/views/personal/personal_user_account_screen.dart';

class UserAccountScreen extends StatefulWidget {
  const UserAccountScreen({super.key, required this.heroTag});

  static const route = 'user_account_screen';

  final String heroTag;

  @override
  State<UserAccountScreen> createState() => _UserAccountScreenState();
}

class _UserAccountScreenState extends State<UserAccountScreen>
    with SingleTickerProviderStateMixin {
  int currentTab = 0;
  late TabController _tabController;

  String? heroTag;

  @override
  void initState() {
    super.initState();
    heroTag = widget.heroTag;
    _tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  final List<Widget> _tabs = [
    PersonalUserAccountScreen(),
    BusinessUserAccounScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "My Account",
        // action: [
        //   GestureDetector(
        //     onTap: _showSettingsSheet,
        //     child: SizedBox(
        //       width: 50,
        //       child: SvgPicture.asset(SvgAssets.settingsIcon),
        //     ),
        //   )
        // ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 44,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: kTabContainerColor,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: TabBar.secondary(
                indicator: BoxDecoration(
                  color: kWhite,
                  borderRadius: BorderRadius.circular(20),
                ),
                dividerColor: Colors.transparent,
                unselectedLabelColor: kLightGreyTextColor,
                controller: _tabController,
                // labelColor: LittleColors.black,
                tabs: [
                  Tab(
                      child: AppText(
                    "Personal",
                    size: 14,
                    weight: FontWeight.w600,
                  )),
                  Tab(
                    child: AppText(
                      "Business Account",
                      size: 14,
                      weight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                controller: _tabController,
                children: _tabs,
              ),
            ),
          ],
        ),
      ),
    );
  }

  _showSettingsSheet() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return AccountSettingsScreen();
      },
    );
  }
}
