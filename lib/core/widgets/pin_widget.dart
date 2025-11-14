// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/typedefs.dart';
import 'package:pinput/pinput.dart';

class AppPinInputWidget extends StatefulWidget {
  final TextEditingController? controller;
  final OnChanged<String>? onChanged;
  final OnChanged<String> onCompleted;
  final bool autoFocus;
  final TextStyle? textStyle;
  final int? length;

  AppPinInputWidget({
    this.controller,
    this.onChanged,
    required this.onCompleted,
    this.autoFocus = true,
    this.textStyle,
    this.length = 6,
  });

  @override
  State<StatefulWidget> createState() {
    return _AppPinInputWidgetState();
  }
}

class _AppPinInputWidgetState extends State<AppPinInputWidget> {
  final focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 52,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 14,
        color: kContrastColor,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kFormFieldStrokeColor, width: 1),
      ),
    );
    return Table(
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      columnWidths: {
        0: FlexColumnWidth(.5),
        1: FlexColumnWidth(9),
        2: FlexColumnWidth(.5),
      },
      children: [
        TableRow(
          children: [
            SizedBox(),
            Pinput(
              controller: widget.controller,
              focusNode: focusNode,
              androidSmsAutofillMethod:
                  AndroidSmsAutofillMethod.smsUserConsentApi,
              listenForMultipleSmsOnAndroid: true,
              defaultPinTheme: defaultPinTheme,
              keyboardType: TextInputType.number,
              closeKeyboardWhenCompleted: true,
              separatorBuilder: (index) => const SizedBox(width: 8),
              hapticFeedbackType: HapticFeedbackType.lightImpact,
              obscureText: true,
              obscuringCharacter: '●',
              length: widget.length!,
              onCompleted: (pin) {
                FocusScope.of(context).requestFocus(FocusNode());
                if (widget.controller != null) {
                  widget.controller?.text = pin;
                }
                widget.onCompleted(pin);
              },
              // onChanged: (value) {
              //   debugPrint('onChanged: $value');
              // },
              cursor: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 2,
                    height: 22,
                    color: kContrastColor,
                  ),
                ],
              ),
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kContrastColor, width: 1),
                ),
              ),
              disabledPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kFormFieldStrokeColor, width: 1),
                ),
              ),
              submittedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: kFormFieldStrokeColor, width: 1),
                ),
              ),
              errorPinTheme: defaultPinTheme.copyBorderWith(
                border: Border.all(color: Colors.redAccent),
              ),
            ),
            SizedBox(),
          ],
        )
      ],
    );
  }
}
