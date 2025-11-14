// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/models/charge_card_req.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/qr_pay/cards_widget.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/widgets/enter_pin_widget.dart';

import '../../../../../../core/core.dart';

class PayWithQrSheet extends StatefulWidget {
  const PayWithQrSheet({
    super.key,
    required this.amount,
    required this.eposTerminalId,
    required this.eposSerialNumber,
    required this.discountAmount,
  });

  final String amount;
  final String eposTerminalId;
  final String eposSerialNumber;
  final String discountAmount;

  @override
  State<PayWithQrSheet> createState() => _PayWithQrSheetState();
}

class _PayWithQrSheetState extends State<PayWithQrSheet> {
  final TextEditingController _searchController = TextEditingController();

  late HomeBloc _homeBloc;
  late List<CustomerData> _customerCards;
  CustomerData? _selectedCard;

  late IdBloc _idBloc;

  @override
  void initState() {
    _homeBloc = context.read<HomeBloc>();
    _customerCards = List.from(_homeBloc.state.customerCardResponse!.data!);
    _idBloc = context.read<IdBloc>();

    super.initState();
  }

  void _onCardSelected(CustomerData card) {
    HapticFeedback.lightImpact();
    setState(() => _selectedCard = card);
  }

  bool _selected() {
    return _selectedCard != null;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height <= 700;

    return BlocConsumer<IdBloc, IdState>(
      listener: (context, state) {
        if (state is ChargingCard) {
          MyApp.of(context)?.showLoaderOverlay("Processing payment...");
        }
        if (state is CardChargedSuccessfully) {
          MyApp.of(context)?.hideLoaderOverLay();
          showTransactionStatus(
            title: "Transaction Successful",
            errorMessage: "",
            amountStr: widget.amount,
            customerName: state
                .chargeCardNfcRes!.data!.transactionInfo!.organizationName!,
            error: false,
            context: context,
          );
          // print("Response: ${state.chargeCardNfcRes!.data!.organizationName}");
        }
        if (state is CardChargeError) {
          MyApp.of(context)?.hideLoaderOverLay();
          showTransactionStatus(
            title: "Transaction Failed",
            errorMessage: state.errMsg,
            amountStr: "",
            customerName: "",
            error: true,
            context: context,
          );
        }
      },
      builder: (context, state) {
        return Container(
          color: kWhite,
          padding: EdgeInsets.only(
              left: 24, top: isSmallScreen ? 36 : 64, right: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 20),
                  HeadingText(
                    "Scan to pay",
                    weight: FontWeight.w700,
                    size: 16,
                  ),
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      onPressed: () => app<AppNavigator>().pop(),
                      padding: EdgeInsets.zero,
                      icon: Icon(CupertinoIcons.clear,
                          size: 24, color: kDarkGreyColor),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              HeadingText(
                "Select wallet",
                weight: FontWeight.w700,
                size: 24,
              ),
              AppText(
                "Select a wallet to pay from",
                size: 16,
                weight: FontWeight.w400,
                color: kDarkGreyTextColor,
              ),
              SizedBox(height: 10),
              SearchField(
                searchController: _searchController,
                hint: "Search wallet",
                padding: EdgeInsets.only(top: 8),
                onChange: (str) => (),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: _customerCards.length,
                  itemBuilder: (context, index) {
                    final cards = _customerCards[index];
                    return GestureDetector(
                      onTap: () => _onCardSelected(cards),
                      child: CardWidget(
                        customerData: cards,
                        isSelected: _selectedCard == cards,
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: AppButton.elevated(
                  onTap: () => _showInputPinSheet(_selectedCard?.cardPan ?? ''),
                  disabled: !_selected(),
                  text: "Pay $currency${widget.amount}",
                ),
              )
            ],
          ),
        );
      },
    );
  }

  void _showInputPinSheet(String cardPan) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return EnterPinSheet(
          title: "Enter your pin",
          length: 4,
          header: "Scan to pay",
          subtitle: "Enter your transaction PIN",
          onDigitsEntered: (String? pin) {
            final pref = app<AuthPreferences>();
            final eposTerminalId = widget.eposTerminalId;
            final eposSerialNumber = widget.eposSerialNumber;
            final transactionPin = pin;

            final double? discountAmountDouble =
                double.tryParse(widget.discountAmount);
            final double discountAmount = discountAmountDouble ?? 0.0;

            final double? amountDouble = double.tryParse(widget.amount);
            final double amount = amountDouble ?? -1.0;

            String stringToHash =
                '$amount$cardPan${widget.eposTerminalId}${widget.eposSerialNumber}';
            String secretKey = '--SECRET--';

            Hmac hmacSha256 = Hmac(sha256, utf8.encode(secretKey));
            Digest hmacSha256Digest =
                hmacSha256.convert(utf8.encode(stringToHash));

            final chargeCardReq = ChargeCardReq(
              eposTerminalId: eposTerminalId,
              eposTerminalSerialNumber: eposSerialNumber,
              cardPan: cardPan,
              discountInPercent: discountAmount,
              transactionPin: transactionPin,
              hash: hmacSha256Digest.toString(),
              channel: "qrcode",
              amount: amount,
              sessionId: pref.sessionId,
            );

            _idBloc.add(ScanToPayWithQr(chargeCardReq));
          },
        );
      },
    );
  }

  showTransactionStatus({
    required final String title,
    required final String errorMessage,
    required final String amountStr,
    required final String customerName,
    required final bool error,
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
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: IconButton(
                      onPressed: () {
                        app<AppNavigator>().popUntilNamed(DashboardHome.route);
                      },
                      padding: EdgeInsets.zero,
                      icon: Icon(CupertinoIcons.clear,
                          size: 24, color: kDarkGreyColor),
                    ),
                  ),
                ],
              ),
              Spacer(),
              if (error)
                Column(
                  children: [
                    CircularContainer(
                      asset: SvgAssets.errorIcon,
                      color: kErrorColor,
                      margin: EdgeInsets.all(0),
                      size: 64,
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 10, bottom: 5),
                      child: HeadingText(
                        title.value,
                        weight: FontWeight.w700,
                        size: 22,
                      ),
                    ),
                    AppText(
                      errorMessage,
                      size: 16,
                      align: TextAlign.center,
                      color: kDarkGreyTextColor,
                    ),
                  ],
                )
              else
                Column(
                  children: [
                    Image.asset(
                      ImageAssets.money,
                      width: 111.30,
                      height: 120,
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 10, bottom: 5),
                      child: HeadingText(
                        title.value,
                        weight: FontWeight.w700,
                        size: 22,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: "We have made a payment of ",
                        style: TextStyle(
                          color: kDarkGreyTextColor,
                          fontFamily: 'Rethink Sans',
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(
                            text: "$currency$amountStr",
                            style: TextStyle(
                              color: kContrastColor,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              fontFamily:
                                  Platform.isIOS ? "Rethink Sans" : 'Geist',
                            ),
                          ),
                          TextSpan(
                            text: " to ",
                            style: TextStyle(
                              color: kDarkGreyTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: customerName,
                            style: TextStyle(
                              color: kContrastColor,
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: AppButton.elevated(
                  text: "Close",
                  onTap: () {
                    app<AppNavigator>().popUntilNamed(DashboardHome.route);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
