import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/employee/debit_card_screen.dart';

class CancelCardSheet extends StatefulWidget {
  const CancelCardSheet({super.key});

  @override
  State<CancelCardSheet> createState() => _CancelCardSheetState();
}

class _CancelCardSheetState extends State<CancelCardSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Column(children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: IconButton(
                  onPressed: () => app<AppNavigator>().pop(),
                  padding: EdgeInsets.zero,
                  icon: Icon(CupertinoIcons.chevron_down,
                      size: 22, color: kDarkGreyColor),
                ),
              ),
              SizedBox(height: 20),
              // SizedBox(
              //   width: 400,
              //   child: Padding(
              //     padding: const EdgeInsets.only(left: 50.0, right: 50),
              //     child: DebitCardWidget(balance: "", idName: "", date: ""),
              //   )),
              Center(
                child: HeadingText(
                  "Cancel Card?",
                  size: 22,
                  align: TextAlign.center,
                ),
              ),
              SizedBox(height: 10),
              AppText(
                "Cards you block will no longer be able to carry out any transactions on your account. This action can’t be reversed.",
                color: kDarkGreyTextColor,
                align: TextAlign.center,
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 5.0),
                child: AppButton.elevated(
                  backgroundColor: kDeleteColor,
                  text: "Cancel Card",
                  onTap: () => app<AppNavigator>().pop(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: AppButton.outlined(
                  text: "Cancel",
                  onTap: () => app<AppNavigator>().pop(),
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
