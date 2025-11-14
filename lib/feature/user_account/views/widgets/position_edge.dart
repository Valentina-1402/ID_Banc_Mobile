// ignore_for_file: prefer_const_declarations

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';

class PositionEdge extends StatelessWidget {
  const PositionEdge({
    super.key,
    this.left = false,
    this.right = false,
    this.top = false,
    this.bottom = false,
  });

  final bool left;
  final bool right;
  final bool top;
  final bool bottom;

  @override
  Widget build(BuildContext context) {
    final border = BorderSide(color: kWhite, width: 3);
    final none = BorderSide.none;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        border: Border(
          left: left ? border : none,
          right: right ? border : none,
          bottom: bottom ? border : none,
          top: top ? border : none,
        ),
      ),
    );
  }
}
