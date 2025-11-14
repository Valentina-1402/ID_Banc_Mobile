// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    Key? key,
    this.hint,
    this.height,
    this.onChange,
    this.maxLines = 1,
    this.onFieldSubmitted,
    this.focus,
    this.inputAction,
    this.inputType,
    this.obscureCharacter,
    this.suffix,
    this.prefix,
    this.obscure = false,
    this.hasError = false,
    this.textSize,
    this.borderRadius,
    this.focusNode,
    this.formatters,
    this.margin,
    this.align,
    this.contentPadding,
    this.hasBorder = true,
    this.minLines = 1,
    this.suffixIconConstraint,
    required this.controller,
  }) : super(key: key);

  final TextEditingController controller;
  final FocusNode? focusNode;

  final String? hint;
  final bool? focus;
  final bool obscure;
  final String? obscureCharacter;
  final bool hasError;
  final int maxLines;
  final TextInputAction? inputAction;
  final TextInputType? inputType;
  final Function(String?)? onChange;
  final Function(String)? onFieldSubmitted;
  final Widget? suffix;
  final Widget? prefix;
  final double? textSize;
  final BorderRadius? borderRadius;
  final double? height;
  final List<TextInputFormatter>? formatters;
  final TextAlign? align;
  final EdgeInsets? contentPadding;
  final BoxConstraints? suffixIconConstraint;
  final int minLines;

  final EdgeInsets? margin;

  final bool hasBorder;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: widget.margin ?? EdgeInsets.only(bottom: 8),
      height: widget.height ?? 48,
      child: TextFormField(
        focusNode: widget.focusNode,
        controller: widget.controller,
        textInputAction: widget.inputAction,
        keyboardType: widget.inputType,
        onChanged: widget.onChange,
        obscureText: widget.obscure,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        obscuringCharacter: IDBancStrings.mediumDot,
        onFieldSubmitted: widget.onFieldSubmitted,
        cursorHeight: 18,
        cursorColor: kContrastColor,
        inputFormatters: widget.formatters,
        scrollPadding: EdgeInsets.zero,
        textAlign: widget.align ?? TextAlign.start,
        style: TextStyle(
          color: kContrastColor,
          fontSize: widget.textSize ?? 14,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: widget.hint,
          suffixIcon: widget.suffix,
          prefixIcon: widget.prefix,
          suffixStyle: TextStyle(color: kContrastColor),
          suffixIconConstraints: widget.suffixIconConstraint,
          contentPadding: widget.contentPadding ??
              EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          hintStyle: TextStyle(
            color: kHintStyleColor,
            fontSize: widget.textSize ?? 15,
            fontWeight: FontWeight.w400,
          ),
          border: widget.hasBorder
              ? OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide:
                      BorderSide(color: kFormFieldStrokeColor, width: 1),
                )
              : OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide: BorderSide.none,
                ),
          enabledBorder: widget.hasBorder
              ? OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide:
                      BorderSide(color: kFormFieldStrokeColor, width: 1),
                )
              : OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide: BorderSide.none,
                ),
          focusedBorder: widget.hasBorder
              ? OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide: BorderSide(color: kContrastColor, width: 1),
                )
              : OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide: BorderSide.none,
                ),
          errorBorder: widget.hasBorder
              ? OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide: BorderSide(color: kErrorColor, width: 1),
                )
              : OutlineInputBorder(
                  borderRadius: widget.borderRadius ?? kBorderRadius,
                  borderSide: BorderSide.none,
                ),
        ).applyDefaults(InputDecorationTheme(
          contentPadding: widget.contentPadding ??
              EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        )),
      ),
    );
  }
}
