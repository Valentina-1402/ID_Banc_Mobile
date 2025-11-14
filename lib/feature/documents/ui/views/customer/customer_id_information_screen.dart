// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, use_build_context_synchronously

import 'dart:io';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/widgets/inline_loader.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/bloc%202/payment_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_tabs/details.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_tabs/transactions.dart';

class CustomerIdInformationScreen extends StatefulWidget {
  const CustomerIdInformationScreen({super.key, required this.customerData});

  final CustomerData customerData;

  static const route = 'customer_id_information_screen';

  @override
  State<CustomerIdInformationScreen> createState() =>
      _CustomerIdInformationScreenState();
}

class _CustomerIdInformationScreenState
    extends State<CustomerIdInformationScreen>
    with SingleTickerProviderStateMixin {
  late PaymentBloc _paymentBloc;
  late IdBloc _idBloc;

  late CustomerData _customerResData;

  int currentTab = 0;
  late TabController _tabController;
  late List<Widget> _tabs;

  @override
  void initState() {
    _paymentBloc = context.read<PaymentBloc>();
    _idBloc = context.read<IdBloc>();

    _customerResData = widget.customerData;
    _fetchAllTransactions();
    _tabController = TabController(
      length: 2,
      vsync: this,
    );

    _tabs = [
      DetailsTab(
        accountNumber: _customerResData.accountNumber ?? '',
        accountName: _customerResData.accountName ?? '',
        cardStatus: _customerResData.status!,
        cardI: _customerResData.cardId!,
      ),
      TransactionsTab(),
    ];
    super.initState();
  }

  bool isMenuOpen = false;
  // int? _selectedValue;

  bool isCardFrozen = false;

  // void toggleCardFreeze() {
  //   setState(() => isCardFrozen = !isCardFrozen);
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(hasLeading: true, title: "Customer Card"),
      backgroundColor: kWhite,
      body: BlocConsumer<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state is PaymentError) {
            MyApp.of(context)?.hideLoaderOverLay();
            // app<MessageService>().showError(context, state.errorMessage);
          }
        },
        builder: (context, state) {
          // final allTransaction = state.stateProps.filteredTransactions;
          // final isLoading =
          //     state is LoadingTransactions || state is LoadingMoreTransactions;

          // final transactionsToShow = allTransaction.take(5).toList();
          // String? lastDate;

          if (state is LoadingTransactions ||
              state is LoadingPendingTransactions) {}

          return BlocConsumer<IdBloc, IdState>(
            listener: (context, state) {
              if (state is FreezingCustomerCard) {}
              if (state is CardFrozenSuccessfully) {}
              if (state is CardFrozenError) {
                app<MessageService>().showError(context, state.errMsg);
              }
            },
            builder: (context, state) {
              final initialCardStatus = widget.customerData.status;
              final updatedCardStatus = state is CardFrozenSuccessfully
                  ? state.freezeCardRes!.data!.status
                  : initialCardStatus;

              final isCardFrozen = updatedCardStatus == "blocked";

              final isLoading = state is FreezingCustomerCard;

              return Padding(
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomerCardWidget(
                      balance:
                          "$currency${widget.customerData.walletBalance?.moneyFormat}",
                      idName: "${widget.customerData.organizationName}",
                      date: widget.customerData.formattedDate,
                      isCardFrozen: isCardFrozen,
                      isLoading: isLoading,
                    ),
                    SizedBox(height: 25),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 40,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: kMutedTabbg,
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: TabBar.secondary(
                        indicator: BoxDecoration(
                          color: kWhite,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        dividerColor: Colors.transparent,
                        unselectedLabelColor: kMutedForebg,
                        controller: _tabController,
                        labelColor: kPrimaryColor2,
                        // labelColor: LittleColors.black,
                        tabs: [
                          Tab(
                              child: Text(
                            "Details",
                            style: TextStyle(
                              fontFamily: 'Rethink Sans',
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          )),
                          Tab(
                            child: Text(
                              "Transactions",
                              style: TextStyle(
                                fontFamily: 'Rethink Sans',
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        physics: NeverScrollableScrollPhysics(),
                        controller: _tabController,
                        children: _tabs,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _fetchAllTransactions() {
    _paymentBloc
        .add(FetchTransactions(page: 1, cardId: widget.customerData.cardId!));
  }

  // void _freezeCard() {
  //   _idBloc.add(FreezeCard(cardId: widget.customerData.cardId!, freeze: true));
  // }

  // void _unfreezeCard() {
  //   _idBloc.add(FreezeCard(cardId: widget.customerData.cardId!, freeze: false));
  // }

  Widget get _customerCardEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Customer Card",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        Container(
          height: 140,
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
                "No Card yet",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              SizedBox(height: 2),
              AppText(
                "Request for a card to enjoy all benefits",
                size: 13,
                color: kLightGreyColor,
              ),
              SizedBox(height: 17),
              SizedBox(
                width: 180,
                child: TabButton(
                  onTap: () {},
                  height: 34,
                  text: "Request Customer Card",
                  icon: SvgPicture.asset(SvgAssets.plusWhite),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget get _recentCardTrasanctionsEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "Recent Transactions",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 15),
        Container(
          // height: 86,
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(24, 20, 12, 16),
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
                "No Transactions Yet",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              SizedBox(height: 2),
              AppText(
                "When you spend, we will display the details here.",
                size: 13,
                color: kLightGreyColor,
              ),
            ],
          ),
        ),
      ],
    );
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

class CustomerCardWidget extends StatelessWidget {
  const CustomerCardWidget(
      {super.key,
      required this.balance,
      required this.isCardFrozen,
      required this.idName,
      required this.date,
      required this.isLoading});

  final String balance;
  final String idName;
  final String date;
  final bool isCardFrozen;
  final bool isLoading;

  Widget get overlayDialog {
    return Positioned.fill(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: 166,
                  height: 48,
                  padding: const EdgeInsets.all(10),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    shadows: [
                      BoxShadow(
                        color: Color(0x3F515151),
                        blurRadius: 40,
                        offset: Offset(0, 0),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(SvgAssets.snow),
                      SizedBox(width: 5),
                      AppText(
                        "Card is Frozen",
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget get loadingOverlay {
    return Positioned.fill(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InlineLoader(strokeColor: kWhite),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 192,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20), color: kIdCardColor2),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 15),
                AppText(
                  "Wallet Balance",
                  weight: FontWeight.w500,
                  size: 14,
                  color: kDimGreyTextColor,
                ),
                // SizedBox(height: 10),
                AppText(
                  balance,
                  weight: FontWeight.w700,
                  size: 24,
                  color: kDimGreyTextColor,
                  fontFamily: Platform.isIOS ? "Rethink Sans" : 'Geist',
                ),
                Spacer(),
                SvgPicture.asset(SvgAssets.cardLine),
                SizedBox(height: 15),
                AppText("ID Issued by $idName",
                    size: 12, weight: FontWeight.w500, color: kIdNameColor2),
                // SizedBox(height: 2),
                AppText("Added on $date",
                    size: 12, weight: FontWeight.w500, color: kIdNameColor2),
              ],
            ),
          ),
          Positioned(
            bottom: -20,
            right: -30,
            child: SvgPicture.asset(
              SvgAssets.customerCardIcon,
              color: kWhite,
            ),
          ),
          if (isCardFrozen) overlayDialog,
          if (isLoading) loadingOverlay,
        ],
      ),
    );
  }
}

class GradientDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color.fromRGBO(255, 255, 255, 0.28),
            Color.fromRGBO(255, 255, 255, 0),
          ],
        ),
      ),
    );
  }
}

class ButtonFreeze extends StatelessWidget {
  const ButtonFreeze({
    super.key,
    required this.title,
    this.buttonType = ButtonType.elevated,
    required this.asset,
    required this.onTap,
  });

  final String title;
  final String asset;
  final ButtonType buttonType;
  final VoidCallback onTap;

  bool get isOutline => buttonType == ButtonType.outline;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => {HapticFeedback.mediumImpact(), onTap()},
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          // boxShadow: _shadow,
          color: kWhite,
          border: Border.all(color: kBorderColor, width: 1.0),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(asset),
            SizedBox(width: 12.0),
            AppText(
              title,
              weight: FontWeight.w700,
              size: 13,
              color: kContrastColor,
            ),
            // Spacer(),
          ],
        ),
      ),
    );
  }
}
