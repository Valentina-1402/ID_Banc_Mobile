// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/core/utils/common.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:timelines/timelines.dart';

class AddBusinessProfileSheet extends StatefulWidget {
  const AddBusinessProfileSheet({super.key});

  @override
  State<AddBusinessProfileSheet> createState() =>
      _AddBusinessProfileSheetState();
}

class _AddBusinessProfileSheetState extends State<AddBusinessProfileSheet> {
  final _setUpSteps = [
    "Business Information",
    "Business Documents",
    "Business representatives",
    "Review and Submit",
  ];

  final _setUpStepsDetails = [
    "Tell us about your business, by providing your business name, type of business and address.",
    "Upload all necessary KYC Documents about your Business or Organization.",
    "Provide information about business owner and principal shareholders.",
    "Review and Submit",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      // padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      top: 24.0, right: 24, left: 24, bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText("Let’s get you started",
                          size: 14, weight: FontWeight.w600),
                      SizedBox(width: 20, height: 20),
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: IconButton(
                          onPressed: () => app<AppNavigator>().pop(),
                          padding: EdgeInsets.zero,
                          icon: Icon(CupertinoIcons.clear,
                              size: 22, color: kDarkGreyColor),
                        ),
                      )
                    ],
                  ),
                ),
                Divider(thickness: 1.0, color: kDividerColor),
                SizedBox(height: 25),
                Padding(
                  padding:
                      const EdgeInsets.only(right: 24, left: 24, bottom: 10),
                  child: HeadingText(
                    "Add a Business Profile",
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 24, left: 24),
                  child: AppText(
                    "Below are some details we require from you to get started with adding a Business Profile.",
                    color: kDarkGreyTextColor,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding:
                        const EdgeInsets.only(right: 24, left: 18, bottom: 10),
                    child: Timeline.tileBuilder(
                      theme: TimelineThemeData(
                        nodePosition: 0,
                        connectorTheme: ConnectorThemeData(
                            thickness: 2, color: kStrokeColor),
                        indicatorTheme:
                            IndicatorThemeData(color: kStepperColor),
                      ),
                      padding: EdgeInsets.only(top: 24),
                      builder: TimelineTileBuilder.connected(
                        itemCount: 4,
                        itemExtent: 100,
                        connectorBuilder: (_, index, __) {
                          return SolidLineConnector(color: kLightBlueColor);
                        },
                        contentsBuilder: (context, index) => SetupItem(
                          index: index,
                          setUpSteps: _setUpSteps,
                          setUpStepsDetails: _setUpStepsDetails,
                        ),
                        indicatorBuilder: ((context, index) => Padding(
                              padding: const EdgeInsets.only(
                                  bottom: 10.0, top: 10, left: 12),
                              child: StepperIndicator(index: index),
                            )),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Spacer(),
          Padding(
            padding: const EdgeInsets.only(
                top: 5.0, bottom: 24.0, left: 24, right: 24),
            child: AppButton.elevated(
              text: "Coming Soon!",
              onTap: () => app<AppNavigator>().pop(),
            ),
          ),
        ],
      ),
    );
  }
}

class SetupItem extends StatelessWidget {
  const SetupItem({
    Key? key,
    required this.index,
    required this.setUpSteps,
    required this.setUpStepsDetails,
  }) : super(key: key);

  final int index;
  final List<String> setUpSteps;
  final List<String> setUpStepsDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(setUpSteps[index], size: 15, weight: FontWeight.w600),
          SizedBox(height: 5),
          if (index != setUpSteps.length - 1)
            Flexible(
              child: AppText(setUpStepsDetails[index],
                  size: 14, weight: FontWeight.w400, color: kDarkGreyTextColor),
            ),
        ],
      ),
    );
  }
}

class StepperIndicator extends StatelessWidget {
  final int index;

  const StepperIndicator({
    Key? key,
    required this.index,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String assetPath = '';

    if (index == 0) {
      assetPath = SvgAssets.briefcase;
    } else if (index == 1) {
      assetPath = SvgAssets.document;
    } else if (index == 2) {
      assetPath = SvgAssets.people;
    } else if (index == 3) {
      assetPath = SvgAssets.review;
    }

    return CircularContainer(
      asset: assetPath,
      assetSize: 16,
      color: kLightBlueColor,
      size: 36,
    );
  }
}
