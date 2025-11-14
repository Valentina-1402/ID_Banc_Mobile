// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class InlineLoader extends StatelessWidget {
  final double size;
  final Color strokeColor;

  const InlineLoader(
      {super.key, this.size = 90, required this.strokeColor});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: LoadingAnimationWidget.threeArchedCircle(
            color: strokeColor ?? Color.fromRGBO(33, 113, 253, 1),
            size: 80,
          ),
        ),
        SvgPicture.asset(SvgAssets.idbancLogo),
      ],
    );
  }
}

class CicleProgressLoader extends StatelessWidget {
  final double size;
  final Color strokeColor;

  const CicleProgressLoader(
      {super.key, this.size = 20, this.strokeColor = kContrastColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(
        backgroundColor: Colors.white,
        strokeWidth: 1.5,
        valueColor: AlwaysStoppedAnimation<Color?>(strokeColor),
      ),
    );
  }
}
