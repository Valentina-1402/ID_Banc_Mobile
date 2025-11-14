import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_network_image.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/nfc/activity_history_screen.dart';

class RecentResidenceCardActivityWidget extends StatefulWidget {
  const RecentResidenceCardActivityWidget({
    super.key,
    required this.items,
  });

  final List<RecentResidenceCardActiivtyModel> items;

  @override
  State<RecentResidenceCardActivityWidget> createState() =>
      _RecentTransactioonWidgetState();
}

class _RecentTransactioonWidgetState extends State<RecentResidenceCardActivityWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.75),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 24, left: 16),
            child: AppText(
              "January 24th, 2024",
              size: 13,
              weight: FontWeight.w700,
              color: kDarkGreyTextColor,
            ),
          ),
          SizedBox(height: 20),
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: widget.items.length,
            padding: EdgeInsets.zero,
            separatorBuilder: (context, index) =>
                Divider(thickness: 0.5, color: kBorderColor, indent: 20),
            itemBuilder: (context, index) {
              final item = widget.items[index];
              return GestureDetector(
                onTap: () {
                  item.onTap();
                },
                child: ListTile(
                  title: AppText(item.title,
                      size: 14, weight: FontWeight.w600, color: kContrastColor),
                  subtitle: AppText(item.subtitle,
                      size: 13, weight: FontWeight.w500, color: kGreySubColor),
                  horizontalTitleGap: 20,
                  trailing: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: AppText(item.check,
                        size: 13,
                        weight: FontWeight.w600,
                        color: kContrastColor),
                  ),
                  // onTap: () => _onTileTapped(item),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 0, horizontal: 18),
                ),
              );
            },
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(
                top: 24.0, bottom: 36.0, right: 48.0, left: 48.0),
            child: Button(
                title: "View all Activities",
                asset: SvgAssets.activityIcon,
                onTap: () => {
                      app<AppNavigator>()
                          .pushNamed(ActivityHistoryScreen.route),
                    }),
          )
        ],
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

class RecentResidenceCardActiivtyModel {
  String title;
  String subtitle;
  String check;
  Color? color;
  VoidCallback onTap;

  RecentResidenceCardActiivtyModel({
    required this.title,
    required this.check,
    required this.color,
    required this.subtitle,
    required this.onTap,
  });
}
