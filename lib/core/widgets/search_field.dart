// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class SearchField extends StatelessWidget {
  const SearchField({
    Key? key,
    this.padding,
    this.onChange,
    this.focusNode,
    required this.hint,
    required TextEditingController searchController,
  })  : _searchController = searchController,
        super(key: key);

  final TextEditingController _searchController;
  final String hint;
  final EdgeInsets? padding;
  final Function(String?)? onChange;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.only(top: 28, bottom: 32),
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 8),
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.0),
          color: const Color.fromRGBO(247, 247, 247, 1),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: TextFormField(
            focusNode: focusNode,
            controller: _searchController,
            keyboardType: TextInputType.text,
            onChanged: onChange,
            cursorHeight: 18,
            cursorColor: kContrastColor,
            scrollPadding: EdgeInsets.zero,
            style: const TextStyle(
              color: kContrastColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 12.0), // Vertically center the text
              prefixIcon: SizedBox(
                width: 36,
                child: Center(
                  child: Icon(
                    CupertinoIcons.search,
                    size: 20,
                    color: Colors.black,
                  ),
                ),
              ),
              hintStyle: const TextStyle(
                color: kLightGreyTextColor,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
