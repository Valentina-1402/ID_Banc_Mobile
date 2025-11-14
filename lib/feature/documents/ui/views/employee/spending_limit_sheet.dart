import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/app_text.dart';
import 'package:id_banc_mobile/core/widgets/input_group.dart';

class SpendingLimiScreen extends StatefulWidget {
  const SpendingLimiScreen({super.key});

  @override
  State<SpendingLimiScreen> createState() => _SpendingLimiScreenState();
}

class _SpendingLimiScreenState extends State<SpendingLimiScreen> {
  final TextEditingController _dailyController = TextEditingController();
  final TextEditingController _weeklyController = TextEditingController();
  final TextEditingController _monthlyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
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
            mainAxisAlignment: MainAxisAlignment.start,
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
              AppText(
                "Spending Limit",
                size: 24,
                weight: FontWeight.w700,
                // align: TextAlign.center,
              ),
              SizedBox(height: 10),
              AppText(
                "The limit determines the amount that can be spent or withdrawn using this debit card per month",
                color: kDarkGreyTextColor,
                // height: 1.5,
              ),
              SizedBox(height: 20),
              InputGroup(
                controller: _dailyController,
                label: "Daily",
                hint: "Enter amount",
                // error: _emailError,
                type: TextInputType.emailAddress,
                action: TextInputAction.next,
                // onFieldSubmitted: (_) =>
                //     FocusScope.of(context).requestFocus(_emailFocusNode),
                // onChange: (str) => _clearError(),
              ),
              SizedBox(height: 20),
              InputGroup(
                controller: _weeklyController,
                label: "Weekly",
                hint: "Enter amount",
                // error: _emailError,
                type: TextInputType.emailAddress,
                action: TextInputAction.next,
                // onFieldSubmitted: (_) =>
                //     FocusScope.of(context).requestFocus(_emailFocusNode),
                // onChange: (str) => _clearError(),
              ),
              SizedBox(height: 20),
              InputGroup(
                controller: _monthlyController,
                label: "Monthly",
                hint: "Enter amount",
                // error: _emailError,
                type: TextInputType.emailAddress,
                action: TextInputAction.next,
                // onFieldSubmitted: (_) =>
                //     FocusScope.of(context).requestFocus(_emailFocusNode),
                // onChange: (str) => _clearError(),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: AppButton.elevated(
                  text: "Save Limit",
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
