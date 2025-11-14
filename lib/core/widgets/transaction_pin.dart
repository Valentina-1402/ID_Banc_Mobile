import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/extensions/extensions.dart';

class TransactionPinWidget extends StatefulWidget {
  const TransactionPinWidget({
    Key? key,
    this.auxTitle,
    this.auxTitleTapped,
    required this.codes,
    required this.heading,
    required this.subheading,
    required this.onDigitsEntered,
    this.isRetype = false,
    this.showEasyDialog = false,
  }) : super(key: key);

  final VoidCallback onDigitsEntered;
  final String heading;
  final String subheading;
  final String? auxTitle;
  final VoidCallback? auxTitleTapped;
  final ValueNotifier<List<int>> codes;
  final bool isRetype;
  final bool showEasyDialog;

  @override
  State<TransactionPinWidget> createState() => _TransactionPinWidgetState();
}

class _TransactionPinWidgetState extends State<TransactionPinWidget> {
  @override
  void initState() {
    widget.codes.value.clear();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height <= 700;
    return Container(
      padding:
          EdgeInsets.only(left: 20, right: 20, bottom: isSmallScreen ? 24 : 72),
      width: size.width,
      height: size.height,
      child: Column(
        children: [
          Container(
            height: 32,
            margin: EdgeInsets.only(top: isSmallScreen ? 36 : 52),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () => app<AppNavigator>().pop(),
                  icon: const Icon(CupertinoIcons.clear, color: kDarkGreyColor),
                  padding: const EdgeInsets.only(left: 8, bottom: 8, top: 8),
                ),
              ],
            ),
          ),
          const Spacer(),
          HeadingText(widget.heading),
          Padding(
            padding: const EdgeInsets.only(top: 8.0, bottom: 40),
            child: AppText(widget.subheading, size: 15),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PinCodeItem(hasValue: widget.codes.value.isNotEmpty),
              PinCodeItem(hasValue: widget.codes.value.length >= 2),
              PinCodeItem(hasValue: widget.codes.value.length >= 3),
              PinCodeItem(hasValue: widget.codes.value.length >= 4),
            ],
          ),
          if (widget.auxTitle.value.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: isSmallScreen ? 20 : 48),
              child: Text.rich(
                TextSpan(
                  text: widget.auxTitle.value,
                  style: const TextStyle(
                    color: kContrastColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = widget.auxTitleTapped,
                ),
              ),
            ),
          const Spacer(),
          Wrap(
            spacing: 40,
            runSpacing: Platform.isIOS ? 16 : 8,
            children: List.generate(9, (index) {
              return DigitButton(
                  digit: "${index + 1}", onTap: () => _digitTapped(index + 1));
            }),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const SizedBox(width: 80, height: 80),
              DigitButton(digit: "0", onTap: () => _digitTapped(0)),
              InkWell(
                onTap: () => {HapticFeedback.heavyImpact(), _deleteDigits()},
                splashColor: kSecondaryColorVariant,
                borderRadius: BorderRadius.circular(40),
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: Center(
                    child: SvgPicture.asset(SvgAssets.menuInActive,
                        width: 24, height: 16),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  void _digitTapped(int digit) {
    if (widget.codes.value.length < 4) {
      setState(() => widget.codes.value.add(digit));
      if (widget.codes.value.length == 4) {
        if (widget.isRetype) {
          widget.onDigitsEntered();
        } else {
          final uniqueDigits = Set.from(widget.codes.value);
          if (widget.showEasyDialog && uniqueDigits.length < 3) {
            _showEasyPinDialog();
          } else {
            widget.onDigitsEntered();
          }
        }
      }
    }
  }

  void _deleteDigits() {
    if (widget.codes.value.isNotEmpty) {
      setState(() => widget.codes.value.removeLast());
    }
  }

  void _showEasyPinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        final size = MediaQuery.of(context).size.width;
        return Center(
          child: Container(
            width: size * 0.8,
            height: 324,
            padding: const EdgeInsets.only(left: 17, top: 40, right: 17),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                const HeadingText("Easy PIN"),
                const Padding(
                  padding: EdgeInsets.only(top: 12, bottom: 40),
                  child: AppText(
                    "Are you sure you want to set a PIN anyone can guess correctly?",
                    size: 15,
                    height: 1.4,
                    color: kDarkGreyColor,
                    align: TextAlign.center,
                  ),
                ),
                AppButton.elevated(
                  text: "Continue",
                  onTap: () =>
                      {app<AppNavigator>().pop(), widget.onDigitsEntered()},
                ),
                AppButton.flat(onTap: _changePin, text: "Change PIN")
              ],
            ),
          ),
        );
      },
    );
  }

  void _changePin() {
    setState(() => widget.codes.value.clear());
    app<AppNavigator>().pop();
  }
}
