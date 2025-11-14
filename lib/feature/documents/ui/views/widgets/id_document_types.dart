// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:flutter_svg/svg.dart';

class IdDocumentView extends StatefulWidget {
  const IdDocumentView({
    super.key,
    required this.items,
  });

  final List<IdDocumentModel> items;

  @override
  State<IdDocumentView> createState() => _IdDocumentViewState();
}

class _IdDocumentViewState extends State<IdDocumentView> {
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
      separatorBuilder: (context, index) => Container(),
      itemBuilder: (context, index) {
        final item = widget.items[index];
        return InkWell(
          onTap: () {
            item.onTap();
          },
          child: ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: item.color,
              ),
              child: Center(
                child: SvgPicture.asset(
                  item.svgAsset,
                  width: 21.6,
                  height: 16,
                ),
              ),
            ),
            title: AppText(item.title,
                size: 16, weight: FontWeight.w600, color: kContrastColor),
            horizontalTitleGap: 20,
            trailing: Icon(CupertinoIcons.chevron_right,
                size: 16, color: kContrastColor),
            // onTap: () => _onTileTapped(item),
            contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 12),
          ),
        );
      },
    );
  }
}

class IdDocumentModel {
  String svgAsset;
  String title;
  Color? color;
  VoidCallback onTap;
  bool isSelected;

  IdDocumentModel({
    required this.svgAsset,
    required this.title,
    required this.onTap,
    this.color,
    this.isSelected = false,
  });
}
