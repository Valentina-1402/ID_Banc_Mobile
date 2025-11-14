// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.height,
    this.title,
    this.titleWidget,
    this.bottom,
    this.leadingItem,
    this.hasLeading = false,
    this.action,
    this.beforePop,
    this.bgColor = kWhite,
    this.onBackTapped,
    this.overlayStyle,
    this.leadingColor = kBackButtonColor,
    this.titleColor = kContrastColor,
  });

  final double? height;
  final String? title;
  final Widget? leadingItem;
  final bool hasLeading;
  final List<Widget>? action;
  final PreferredSizeWidget? bottom;
  final VoidCallback? beforePop;
  final Color bgColor;
  final Color leadingColor;
  final Color titleColor;
  final Widget? titleWidget;
  final VoidCallback? onBackTapped;
  final SystemUiOverlayStyle? overlayStyle;

  @override
  State<CustomAppBar> createState() => CustomAppBarState();

  @override
  Size get preferredSize => Size(double.infinity, height ?? 54);
}

class CustomAppBarState extends State<CustomAppBar> {
  Widget? leading;

  VoidCallback get defaultBackAction => () {
        if (widget.beforePop != null) widget.beforePop!();
        app<AppNavigator>().pop();
      };

  @override
  void initState() {
    if (widget.hasLeading && widget.leadingItem == null) {
      leading = GestureDetector(
        onTap: widget.onBackTapped ?? defaultBackAction,
        child: AbsorbPointer(
          child: Row(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 14.0),
                child: Icon(
                  Icons.chevron_left_sharp,
                  size: 30,
                  color: widget.leadingColor,
                  semanticLabel: "Back button",
                ),
              ),
              AppText(
                "Back",
                color: widget.leadingColor,
                size: 15,
                weight: FontWeight.w600,
              ),
            ],
          ),
        ),
      );
    } else {
      leading = widget.leadingItem;
    }
    super.initState();
  }

  Widget? get _title {
    if (widget.titleWidget != null) return widget.titleWidget;
    if (widget.title == null) return null;
    return AppText(
      widget.title!,
      color: widget.titleColor,
      size: 16,
      weight: FontWeight.w700,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      right: false,
      left: false,
      child: AppBar(
        leading: leading,
        leadingWidth: 100,
        centerTitle: true,
        title: _title,
        automaticallyImplyLeading: false,
        bottom: widget.bottom,
        forceMaterialTransparency: true,
        elevation: 0,
        foregroundColor: kContrastColor,
        backgroundColor: widget.bgColor,
        actions: widget.action,
        systemOverlayStyle: widget.overlayStyle ??
            SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      ),
    );
  }
}
