// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/widgets/inline_loader.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';

class LivenessVerifySheet extends StatefulWidget {
  const LivenessVerifySheet({super.key});

  static const route = 'liveness_verify_sheet';

  @override
  State<LivenessVerifySheet> createState() => _LivenessVerifySheetState();
}

class _LivenessVerifySheetState extends State<LivenessVerifySheet> {
  late Timer _timer;
  int _currentIndex = 0;
  bool _processingCompleted = false;

  final List<Color> _circleColors = List.generate(4, (_) => Colors.grey);

  @override
  void initState() {
    super.initState();
    _startProcessing();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _startProcessing() {
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      if (_currentIndex < 4) {
        setState(() {
          _currentIndex++;
          _circleColors[_currentIndex - 1] = kCircleColor;
        });
      } else {
        _timer.cancel();
        setState(() {
          _processingCompleted = true;
        });
        showStatusUpdate(
          buttonTitle: "Finish",
          message: "You can start using the app.",
          title: "Verification Successful!",
          buttonTapped: successAction,
          context: context,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 48, horizontal: 20),
      child: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacer(),
                InlineLoader(strokeColor: Color.fromRGBO(33, 113, 253, 1)),
                SizedBox(height: 30),
                AppText(
                  "Verifying Profile....",
                  color: kDarkGreyTextColor,
                  size: 20,
                  weight: FontWeight.w600,
                ),
                SizedBox(height: 35),
                AppText(
                  "Please hold on, we’re running some background checks on your document.",
                  size: 16,
                  weight: FontWeight.w400,
                  color: kDarkGreyTextColor,
                ),
                SizedBox(height: 35),
                for (int i = 0; i < 4; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        CircularContainer(
                          asset: SvgAssets.check,
                          assetSize: 7,
                          color: _circleColors[i],
                          size: 20,
                        ),
                        SizedBox(width: 7),
                        AppText(
                          _getTextForIndex(i),
                          size: 16,
                          weight: FontWeight.w500,
                          color: kDarkGreyTextColor,
                        ),
                      ],
                    ),
                  ),
                Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getTextForIndex(int index) {
    switch (index) {
      case 0:
        return "Photos processed";
      case 1:
        return "Image quality";
      case 2:
        return "Document";
      case 3:
        return "Selfie";
      default:
        return "";
    }
  }

  successAction() =>
      app<AppNavigator>().pushNamedAndRemoveUntil(DashboardHome.route);

  showStatusUpdate({
    required final String title,
    required final String message,
    required final String buttonTitle,
    IconData icon = Icons.check,
    Color iconBgColor = kCircleColor,
    required VoidCallback buttonTapped,
    required BuildContext context,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(24),
          color: kWhite,
          child: Column(
            children: [
              Spacer(),
              StatusWidget(
                  color: iconBgColor,
                  icon: Icon(icon, color: kWhite, size: 36)),
              Padding(
                padding: EdgeInsets.only(top: 40, bottom: 12),
                child: HeadingText(title.value),
              ),
              AppText(
                message.value,
                size: 16,
                align: TextAlign.center,
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: AppButton.elevated(
                  text: buttonTitle,
                  onTap: buttonTapped,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
