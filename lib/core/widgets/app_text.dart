import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    Key? key,
    this.color,
    this.align,
    this.size,
    this.weight,
    this.spacing,
    this.height,
    this.maxLines,
    this.overflow,
    this.fontFamily,
  }) : super(key: key);

  final String text;
  final Color? color;
  final TextAlign? align;
  final double? size;
  final FontWeight? weight;
  final double? spacing;
  final String? fontFamily;
  final double? height;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align ?? TextAlign.start,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        height: height,
        fontSize: size ?? 16,
        letterSpacing: spacing,
        color: color ?? kContrastColor,
        fontFamily: fontFamily ?? 'Rethink Sans',
        fontWeight: weight ?? FontWeight.w400,
      ),
    );
  }
}

class HeadingText extends StatelessWidget {
  const HeadingText(
    this.title, {
    Key? key,
    this.align,
    this.size,
    this.color,
    this.weight,
    this.overflow,
    this.fontFamily,
  }) : super(key: key);

  final String title;
  final TextAlign? align;
  final double? size;
  final FontWeight? weight;
  final String? fontFamily;
  final Color? color;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return AppText(
      title,
      size: size ?? 22,
      color: color ?? kContrastColor,
      fontFamily: fontFamily ?? 'Rethink Sans',
      weight: weight ?? FontWeight.w700,
      align: align ?? TextAlign.center,
      overflow: overflow,
    );
  }
}
