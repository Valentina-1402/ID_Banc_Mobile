import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class SectionDivider extends StatelessWidget {
  const SectionDivider({Key? key, this.title, this.margin}) : super(key: key);

  final String? title;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 24),
      margin: margin ?? const EdgeInsets.only(bottom: 24),
      decoration: const BoxDecoration(color: kSecondaryColor),
      child: Row(
        children: [
          AppText(
            title ?? "",
            size: 14,
            weight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
