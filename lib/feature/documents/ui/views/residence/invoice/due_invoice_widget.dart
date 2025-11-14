import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_network_image.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/transaction_history_screen.dart';

class DueInvoiceWidget extends StatefulWidget {
  const DueInvoiceWidget({
    super.key,
    required this.items,
    required this.date,
  });

  final List<DueInvoiceModel> items;
  final String date;

  @override
  State<DueInvoiceWidget> createState() => _DueInvoiceWidgetState();
}

class _DueInvoiceWidgetState extends State<DueInvoiceWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            widget.date,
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
                      size: 40,
                      isCircular: false,
                      borderRadius: 8),
                  title: AppText(item.title,
                      size: 14, weight: FontWeight.w600, color: kContrastColor),
                  horizontalTitleGap: 15,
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

class DueInvoiceModel {
  String title;
  String amount;
  VoidCallback onTap;

  DueInvoiceModel({
    required this.title,
    required this.amount,
    required this.onTap,
  });
}
