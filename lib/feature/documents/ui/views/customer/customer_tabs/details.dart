// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/scan_to_pay/scan_to_pay.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';

class DetailsTab extends StatefulWidget {
  const DetailsTab(
      {super.key,
      required this.accountNumber,
      required this.accountName,
      required this.cardStatus,
      required this.cardI});

  final String accountNumber;
  final String accountName;
  final String cardI;
  final String cardStatus;

  @override
  State<DetailsTab> createState() => _DetailsTabState();
}

class _DetailsTabState extends State<DetailsTab> {
  late IdBloc _idBloc;

  @override
  void initState() {
    _idBloc = context.read<IdBloc>();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<IdBloc, IdState>(
      listener: (context, state) {
        if (state is CardFrozenError) {
          // MyApp.of(context)?.hideLoaderOverLay();
          app<MessageService>().showError(context, state.errMsg);
        }
      },
      builder: (context, state) {
        final initialCardStatus = widget.cardStatus;
        final updatedCardStatus = state is CardFrozenSuccessfully
            ? state.freezeCardRes!.data!.status
            : initialCardStatus;

        final isCardFrozen = updatedCardStatus == "blocked";

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40),
              AppText(
                "Add cash",
                weight: FontWeight.w500,
                size: 16,
                color: kSecondaryBlack,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: AmountCard(
                      amount: "10,000",
                      onTap: () {
                        _showAccountDetailsSheet(
                          "10,000",
                          widget.accountNumber,
                          widget.accountName,
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: AmountCard(
                      amount: "25,000",
                      onTap: () {
                        _showAccountDetailsSheet(
                          "25,000",
                          widget.accountNumber,
                          widget.accountName,
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: AmountCard(
                      amount: "100,000",
                      onTap: () {
                        _showAccountDetailsSheet(
                          "100,000",
                          widget.accountNumber,
                          widget.accountName,
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              AmountCard(
                amount: "200,000",
                onTap: () {
                  _showAccountDetailsSheet(
                    "200,000",
                    widget.accountNumber,
                    widget.accountName,
                  );
                },
              ),
              SizedBox(height: 30),
              ActionTabButton(
                asset: SvgAssets.snow,
                title: isCardFrozen ? "Unfreeze your card" : "Freeze your card",
                onTap: isCardFrozen
                    ? () {
                        _unfreezeCard();
                      }
                    : () {
                        _freezeCard();
                      },
                frozen: isCardFrozen,
              ),
              SizedBox(height: 20),
              ActionTabButton(
                asset: SvgAssets.qrCodeIcon,
                title: "Scan to Pay",
                onTap: _showQrCodeScanner,
              )
            ],
          ),
        );
      },
    );
  }

  void _freezeCard() {
    _idBloc.add(FreezeCard(cardId: widget.cardI, freeze: true));
  }

  void _unfreezeCard() {
    _idBloc.add(FreezeCard(cardId: widget.cardI, freeze: false));
  }

  _showQrCodeScanner() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return ScanToPay();
      },
    );
  }

  _showAccountDetailsSheet(
      String amount, String accountNumber, String accountName) {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return AccountDetailsSheet(
          amount: amount,
          accountNumber: accountNumber,
          accountName: accountName,
        );
      },
    );
  }
}

class AmountCard extends StatelessWidget {
  const AmountCard(
      {super.key, this.size, required this.amount, required this.onTap});

  final double? size;
  final String amount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        width: size ?? MediaQuery.of(context).size.width,
        padding: EdgeInsets.only(top: 16, bottom: 16, left: 18, right: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          color: kAmountCardColor,
        ),
        child: Center(
          child: AppText(
            "$currency$amount",
            fontFamily: Platform.isIOS ? "Rethink Sans" : 'Geist',
          ),
        ),
      ),
    );
  }
}

class ActionTabButton extends StatelessWidget {
  const ActionTabButton(
      {super.key,
      required this.asset,
      required this.title,
      required this.onTap,
      this.frozen = false});

  final String asset;
  final String title;
  final VoidCallback onTap;
  final bool frozen;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: EdgeInsets.only(top: 16, bottom: 16, left: 14, right: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: kWhite,
          border: Border.all(width: 1, color: kBorderColor),
          // boxShadow: _shadow,
        ),
        child: Row(
          children: [
            SvgPicture.asset(asset, color: kSecondaryBlack),
            SizedBox(width: 15),
            AppText(title,
                color: kSecondaryBlack, size: 14, weight: FontWeight.w600),
            Spacer(),
            if (frozen)
              Row(
                children: [
                  AppText(
                    "FROZEN",
                    size: 14,
                    weight: FontWeight.w400,
                    color: kIconInactive,
                  ),
                  SizedBox(width: 10)
                ],
              ),
            SvgPicture.asset(SvgAssets.chevyLeft),
          ],
        ),
      ),
    );
  }

  List<BoxShadow> get _shadow {
    return [
      BoxShadow(
        color: kBoxBgShadowColor,
        blurRadius: 1.5,
        offset: Offset(0, 0),
        spreadRadius: 0,
      ),
    ];
  }
}

class AccountDetailsSheet extends StatefulWidget {
  const AccountDetailsSheet({
    super.key,
    required this.amount,
    required this.accountNumber,
    required this.accountName,
  });

  final String amount;
  final String accountNumber;
  final String accountName;

  @override
  State<AccountDetailsSheet> createState() => _AccountDetailsSheetState();
}

class _AccountDetailsSheetState extends State<AccountDetailsSheet> {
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
      child: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    AppText("Add funds to wallet",
                        size: 15, weight: FontWeight.w600),
                    SizedBox(width: 20, height: 20),
                  ],
                ),
                SizedBox(height: 50),
                _amount,
                SizedBox(height: 30),
                _accountDetails
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0),
            child: AppButton.elevated(
              text: "Got It!",
              onTap: () => app<AppNavigator>().pop(),
            ),
          ),
        ],
      ),
    );
  }

  Widget get _amount {
    return Container(
      // height: 86,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.75),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            "Transfer to the account details below",
            weight: FontWeight.w400,
            size: 13,
            color: kLightGreyTextColor,
          ),
          // SizedBox(height: 15),
          HeadingText(
            "$currency${widget.amount}",
            fontFamily: Platform.isIOS ? "Rethink Sans" : 'Geist',
          ),
        ],
      ),
    );
  }

  Widget get _accountDetails {
    return Container(
      // height: 86,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        color: kWhite,
        boxShadow: _shadow,
        border: Border.all(color: kBorderColor, width: 0.75),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 5),
          AppText(
            "Account name",
            weight: FontWeight.w500,
            size: 13,
            color: kDarkGreyTextColor,
          ),
          AppText(
            widget.accountName,
            weight: FontWeight.w600,
            size: 16,
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    "Account number",
                    weight: FontWeight.w500,
                    size: 13,
                    color: kDarkGreyTextColor,
                  ),
                  AppText(
                    widget.accountNumber,
                    weight: FontWeight.w600,
                    size: 16,
                  ),
                ],
              ),
              Spacer(),
              GestureDetector(
                  onTap: () => _copyName(widget.accountNumber),
                  child: SvgPicture.asset(SvgAssets.copy)),
            ],
          ),
          SizedBox(height: 10),
          AppText(
            "Bank name",
            weight: FontWeight.w500,
            size: 13,
            color: kDarkGreyTextColor,
          ),
          AppText(
            "Sterling Bank",
            weight: FontWeight.w600,
            size: 16,
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  void _copyName(String accountNumber) async {
    HapticFeedback.mediumImpact();
    await Clipboard.setData(ClipboardData(text: accountNumber));
    if (mounted) {
      app<MessageService>().showSuccessMsg(context, "Account number copied!");
    }
  }

  List<BoxShadow> get _shadow {
    return [
      BoxShadow(
        color: kStrokeBorderColor,
        blurRadius: 16.0,
        offset: Offset(0, 2),
        spreadRadius: 0,
      ),
    ];
  }
}
