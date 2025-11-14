// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/widgets/app_network_image.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/transaction_history_detail_screen.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  static const route = 'transaction_history_screen';

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<TransactionHistoryModel> recentItems = [
    TransactionHistoryModel(
      title: "Groceries",
      subtitle: "Today",
      amount: "N500",
      onTap: () {
        app<AppNavigator>().pushNamed(TransactionHistoryDetailScreen.route);
      },
    ),
    TransactionHistoryModel(
      title: "Light Bills",
      amount: "N500",
      subtitle: "Today",
      onTap: () {
        app<AppNavigator>().pushNamed(TransactionHistoryDetailScreen.route);
      },
    ),
    TransactionHistoryModel(
      title: "Figma Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {
        app<AppNavigator>().pushNamed(TransactionHistoryDetailScreen.route);
      },
    ),
    TransactionHistoryModel(
      title: "Data Subscription",
      amount: "N500",
      subtitle: "Today",
      onTap: () {
        app<AppNavigator>().pushNamed(TransactionHistoryDetailScreen.route);
      },
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {
        app<AppNavigator>().pushNamed(TransactionHistoryDetailScreen.route);
      },
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {
        app<AppNavigator>().pushNamed(TransactionHistoryDetailScreen.route);
      },
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
    TransactionHistoryModel(
      title: "Transportation",
      amount: "N500",
      subtitle: "Today",
      onTap: () {},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "Transactions",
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
            TransactionHistoryWidget(items: recentItems)
          ],
        ),
      ),
    );
  }
}

class TransactionHistoryWidget extends StatefulWidget {
  const TransactionHistoryWidget({
    super.key,
    required this.items,
  });

  final List<TransactionHistoryModel> items;

  @override
  State<TransactionHistoryWidget> createState() =>
      _TransactionHistoryWidgetState();
}

class _TransactionHistoryWidgetState extends State<TransactionHistoryWidget> {
  @override
  void initState() {
    super.initState();
  }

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
                leading: AppNetworkImage(
                    imgUrl: "",
                    title: item.title,
                    size: 48,
                    isCircular: false,
                    borderRadius: 8),
                title: AppText(item.title,
                    size: 14, weight: FontWeight.w600, color: kContrastColor),
                subtitle: AppText(item.subtitle,
                    size: 13, weight: FontWeight.w500, color: kGreySubColor),
                horizontalTitleGap: 20,
                trailing: Text.rich(
                  TextSpan(
                    text: item.amount,
                    style: TextStyle(
                      fontFamily: 'Rethink Sans',
                      color: kContrastColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    children: [
                      TextSpan(
                        text: ".00",
                        style: TextStyle(
                          color: kContrastColor,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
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

class TransactionHistoryModel {
  String title;
  String subtitle;
  String amount;
  VoidCallback onTap;

  TransactionHistoryModel({
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.onTap,
  });
}
