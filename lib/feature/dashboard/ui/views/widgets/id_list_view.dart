// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_id_information_screen.dart';

class IdListViewWidget extends StatefulWidget {
  const IdListViewWidget({super.key, required this.items});

  final List<CustomerData> items;

  @override
  State<IdListViewWidget> createState() => _IdListViewWidgetState();
}

class _IdListViewWidgetState extends State<IdListViewWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: AlwaysScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: widget.items.length,
      padding: EdgeInsets.zero,
      separatorBuilder: (context, index) => Divider(
        color: kStrokeColor,
        thickness: 1,
        height: 1,
        indent: 120,
      ),
      itemBuilder: (context, index) {
        final item = widget.items[index];
        return GestureDetector(
          onTap: () {
            app<AppNavigator>().pushNamed(
              CustomerIdInformationScreen.route,
              arguments: {'customerData': item},
            );
          },
          child: ListTile(
            leading: Container(
              width: 88.12,
              height: 64,
              decoration: ShapeDecoration(
                color: kIdBalanceId2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Center(
                child: SvgPicture.asset(
                  SvgAssets.customerIcon,
                  width: 24,
                  height: 24,
                ),
              ),
            ),
            title: AppText("Customer ID",
                size: 12, weight: FontWeight.w600, color: kDarkGreyTextColor),
            horizontalTitleGap: 20,
            subtitle: AppText(item.organizationName!,
                size: 15, weight: FontWeight.w700, color: kContrastColor),
            trailing: Icon(CupertinoIcons.chevron_right,
                size: 16, color: kContrastColor),
            // onTap: () => _onTileTapped(item),
            contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
          ),
        );
      },
    );
  }
}

class MoreOptionModel {
  String svgAsset;
  String title;
  Color? color;
  String subtitle;
  bool isSelected;

  MoreOptionModel({
    required this.svgAsset,
    required this.title,
    this.color,
    required this.subtitle,
    this.isSelected = false,
  });
}
