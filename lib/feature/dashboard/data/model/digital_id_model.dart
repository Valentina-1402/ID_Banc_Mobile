import 'package:flutter/material.dart';

class DigitalIdItemModel {
  String title;
  String idName;
  String asset;
  Color color;
  Color? idNameColor;
  Color? dateColor;
  Color? balanceBgColor;
  Color? assetColor;
  VoidCallback onTap;

  DigitalIdItemModel({
    required this.title,
    required this.idName,
    required this.asset,
    this.idNameColor,
    this.dateColor,
    required this.balanceBgColor,
    required this.color,
    required this.onTap,
    this.assetColor,
  });
}
