import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class SelectedFileIcon extends StatelessWidget {
  const SelectedFileIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          color: kSecondaryColor, borderRadius: BorderRadius.circular(8)),
      child: Center(child: SvgPicture.asset(SvgAssets.notificationInactive)),
    );
  }
}

class BadgeWidget extends StatelessWidget {
  const BadgeWidget({
    Key? key,
    required this.bgColor,
    required this.icon,
    this.size = 18,
  }) : super(key: key);

  final Color bgColor;
  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(shape: BoxShape.circle, color: bgColor),
      child: Icon(icon, size: 10, color: kWhite),
    );
  }
}
