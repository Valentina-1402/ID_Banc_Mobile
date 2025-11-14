import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/widgets/search_field.dart';

class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key});

  static const route = 'activity_history_screen';

  @override
  State<ActivityHistoryScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<ActivityHistoryModel> recentItems = [
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckInColor,
      check: "Check in",
      onTap: () {},
    ),
    ActivityHistoryModel(
      title: "Yaba Office",
      subtitle: "Jan 29 2024, 08:00 AM",
      color: kCheckedOutColor,
      check: "Checked out",
      onTap: () {},
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Activities",
        action: [
          SizedBox(
            width: 50,
            child: GestureDetector(
              onTap: () => {},
              child: SvgPicture.asset(SvgAssets.filterIcon),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 24),
        child: Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchField(
                  searchController: _searchController,
                  hint: "Search transactions",
                  // focusNode: _searchFocusNode,
                  padding: EdgeInsets.only(top: 8),
                  onChange: (str) => (),
                ),
              ],
            ),
            SizedBox(height: 20),
            ActivityHistoryWidget(items: recentItems)
          ],
        ),
      ),
    );
  }
}

class ActivityHistoryWidget extends StatefulWidget {
  const ActivityHistoryWidget({super.key, required this.items});

  final List<ActivityHistoryModel> items;

  @override
  State<ActivityHistoryWidget> createState() => _ActivityHistoryWidgetState();
}

class _ActivityHistoryWidgetState extends State<ActivityHistoryWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "January 24th, 2024",
          size: 13,
          weight: FontWeight.w700,
          color: kDarkGreyTextColor,
        ),
        SizedBox(height: 20),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.items.length,
          padding: EdgeInsets.zero,
          separatorBuilder: (context, index) =>
              Divider(thickness: 0.5, color: kBorderColor),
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
                      size: 13, weight: FontWeight.w600, color: kContrastColor),
                ),
                // onTap: () => _onTileTapped(item),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 0, horizontal: 0),
              ),
            );
          },
        ),
        SizedBox(height: 20),
      ],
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

class ActivityHistoryModel {
  String title;
  String subtitle;
  String check;
  Color? color;
  VoidCallback onTap;

  ActivityHistoryModel({
    required this.title,
    required this.check,
    required this.color,
    required this.subtitle,
    required this.onTap,
  });
}
