// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/user_account/views/business/add_business_profile_sheet.dart';

class BusinessUserAccounScreen extends StatefulWidget {
  const BusinessUserAccounScreen({super.key});

  @override
  State<BusinessUserAccounScreen> createState() =>
      _BusinessUserAccounScreenState();
}

class _BusinessUserAccounScreenState extends State<BusinessUserAccounScreen> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 35),
        _addBusinessProfile,
      ],
    );
  }

  Widget get _addBusinessProfile {
    return Container(
      height: 417,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(ImageAssets.addBusiness, height: 88, width: 70.4),
          SizedBox(height: 30),
          HeadingText("Add a Business Profile", size: 16),
          SizedBox(height: 10),
          AppText(
            "Provide your business information and CAC document to create a profile on ID Banc.",
            align: TextAlign.center,
            size: 14,
            color: kLightGreyTextColor,
          ),
          SizedBox(height: 20),
          SizedBox(
            width: 160,
            child: TabButton(
              onTap: _showRegisterBusiness,
              height: 34,
              text: "Register a Business",
              icon: SvgPicture.asset(SvgAssets.plusWhite),
            ),
          ),
        ],
      ),
    );
  }

  List<BoxShadow> get _shadow {
    return [
      BoxShadow(
        color: kContainerShadowColor,
        blurRadius: 16.0,
        offset: Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }

  _showRegisterBusiness() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return AddBusinessProfileSheet();
      },
    );
  }
}
