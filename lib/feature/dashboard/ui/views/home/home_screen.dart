// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, use_build_context_synchronously

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/core/widgets/app_network_image.dart';
import 'package:id_banc_mobile/core/widgets/inline_loader.dart';
import 'package:id_banc_mobile/feature/authentication/ui/bloc/authentication_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_event.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_state.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/connect/connect_screen.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home/view_id_screen.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/add_new_document_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer_id_information_screen.dart';
import 'package:id_banc_mobile/feature/user_account/views/user_account_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // late HomeBloc _homeBloc;
  late IdBloc _idBloc;

  @override
  void initState() {
    // _homeBloc = context.read<HomeBloc>();
    _idBloc = context.read<IdBloc>();
    _fetchAvailableCards();
    waitAndExec(duration: Duration(seconds: 2), () {
      _genrateSession();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final fullName = app<AuthPreferences>().fullName;
    final firstName = fullName.split(' ').first;

    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {},
      builder: (context, state) {
        final allCustomerCards = state.customerCardResponse?.data ?? [];
        final isLoading = state is FetchingAvailableCards;

        return RefreshIndicator(
          onRefresh: _refreshScreen,
          color: kPrimaryColor2,
          backgroundColor: kWhite,
          edgeOffset: 64,
          strokeWidth: 1.5,
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          HeadingText(
                            "Welcome, $firstName",
                            size: 22,
                            weight: FontWeight.w500,
                          ),
                          _profileIcon,
                        ],
                      ),
                      SizedBox(height: 20),
                      _userInfo,
                      SizedBox(height: 35),
                      if (isLoading) ...[
                        Padding(
                          padding: const EdgeInsets.only(top: 200.0),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                InlineLoader(
                                    strokeColor:
                                        Color.fromRGBO(33, 113, 253, 1)),
                                SizedBox(height: 30),
                                AppText(
                                  "Loading customer cards...",
                                  color: kDarkGreyTextColor,
                                  size: 16,
                                  weight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ),
                        ),
                        // SizedBox(height: 200),
                      ] else if (allCustomerCards.isEmpty) ...[
                        _digitIdsEmpty,
                        SizedBox(height: 200),
                      ] else ...[
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText(
                                  "MY DIGITAL IDs (${allCustomerCards.length.toString()})",
                                  weight: FontWeight.w700,
                                  size: 14,
                                  color: kLightGreyTextColor,
                                ),
                                if (allCustomerCards.length >= 5)
                                  GestureDetector(
                                    onTap: () {
                                      HapticFeedback.lightImpact();
                                      app<AppNavigator>()
                                          .pushNamed(ViewIdScreen.route);
                                    },
                                    child: Container(
                                      // width: 78,
                                      // height: 32,
                                      padding: EdgeInsets.only(
                                          top: 8,
                                          bottom: 8,
                                          left: 12,
                                          right: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        color: kCircleAssetColor,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          AppText("View all",
                                              size: 12,
                                              weight: FontWeight.w600,
                                              color: kIconTextColor),
                                          SizedBox(width: 5),
                                          SvgPicture.asset(SvgAssets.chevyLeft),
                                        ],
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 15),
                            SizedBox(
                              width: size.width,
                              height: 420,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                padding: EdgeInsets.only(right: 10),
                                itemCount: allCustomerCards.length + 1,
                                itemBuilder: (context, index) {
                                  if (index < allCustomerCards.length) {
                                    final cards = allCustomerCards[index];
                                    return DigitalIdCards(customerData: cards);
                                  } else {
                                    return AddNewDocumentCard();
                                  }
                                },
                              ),
                            ),
                            SizedBox(height: 200),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                // SizedBox(height: 44),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _fetchAvailableCards() async {
    final homeBloc = context.read<HomeBloc>();
    homeBloc.add(FetchAvailableCustomerIds());
  }

  Future<void> _genrateSession() async {
    final idBloc = context.read<IdBloc>();
    idBloc.add(GenerateSessionId());
  }

  Future<void> _refreshScreen() async {
    HapticFeedback.lightImpact();
    final homeBloc = context.read<HomeBloc>();
    homeBloc.add(FetchAvailableCustomerIds());
  }

  Widget get _profileIcon {
    final gender = app<AuthPreferences>().gender;

    return Hero(
      tag: "heroTag",
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            width: 2,
            color: kPrimaryColor2,
          ),
        ),
        child: Center(
          child: Image.asset(
            gender == "male"
                ? ImageAssets.maleAvaar
                : gender == "female"
                    ? ImageAssets.femaleAvatar
                    : ImageAssets.generalAvatar,
          ),
        ),
      ),
    );
  }

  _showIdDocuments() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return AddNewDocumentSheet();
      },
    );
  }

  Widget get _digitIdsEmpty {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          "MY DIGITAL IDs",
          weight: FontWeight.w700,
          size: 14,
          color: kLightGreyTextColor,
        ),
        SizedBox(height: 25),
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
                "No IDs yet",
                size: 15,
                weight: FontWeight.w700,
                color: kContrastColor,
              ),
              SizedBox(height: 2),
              AppText(
                "Explore IDs to add to your digital wallet.",
                size: 13,
                color: kLightGreyColor,
              ),
              SizedBox(height: 17),
              SizedBox(
                width: 120,
                child: TabButton(
                  onTap: scanQR,
                  height: 34,
                  text: "Add ID Wallet",
                  icon: SvgPicture.asset(SvgAssets.plusWhite),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _scanBarcode = 'Unknown';

  Future<void> scanQR() async {
    String barcodeScanRes;
    try {
      barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
        '#ff6666',
        'Cancel',
        false,
        ScanMode.QR,
      );
      if (barcodeScanRes != '-1') {
        _idBloc.add(OrganizationCardScheme(cardNumber: barcodeScanRes));
      }
    } on PlatformException {
      barcodeScanRes = 'Failed to get platform version.';
    }
    if (!mounted) return;
    setState(() => _scanBarcode = barcodeScanRes);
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

  Widget get _userInfo {
    final fullName = app<AuthPreferences>().fullName;
    final email = app<AuthPreferences>().emailAddress;

    return BlocBuilder<AuthenticationBloc, AuthenticationState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            app<AppNavigator>().pushNamed(
              UserAccountScreen.route,
              arguments: {'heroTag': "heroTag"},
            );
          },
          child: Container(
            height: 80,
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
            decoration: BoxDecoration(
              color: kWhite,
              boxShadow: _shadow,
              border: Border.all(color: kBorderColor, width: 0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                AppNetworkImage(imgUrl: "", title: fullName, size: 48),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: AppText(fullName,
                              weight: FontWeight.w700,
                              size: 17,
                              overflow: TextOverflow.ellipsis),
                        ),
                        AppText(email,
                            size: 14,
                            overflow: TextOverflow.ellipsis,
                            color: kDarkGreyTextColor),
                      ],
                    ),
                  ),
                ),
                Icon(CupertinoIcons.chevron_right, size: 16)
              ],
            ),
          ),
        );
      },
    );
  }
}

List<BoxShadow> get _shadow {
  return [
    BoxShadow(
      color: kBalanceBgShadowIcon,
      blurRadius: 16.0,
      offset: Offset(0, 0),
      spreadRadius: 0,
    ),
  ];
}

class DigitalIdCards extends StatelessWidget {
  const DigitalIdCards({super.key, required this.customerData});
  final CustomerData customerData;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        app<AppNavigator>().pushNamed(
          CustomerIdInformationScreen.route,
          arguments: {'customerData': customerData},
        );
      },
      child: Container(
        width: 310,
        height: 360,
        margin: EdgeInsets.only(top: 16, right: 10),
        decoration: BoxDecoration(
          color: kIdCardColor2,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(SvgAssets.customerIcon),
                      SizedBox(width: 7),
                      AppText(
                        "Customer Wallet",
                        weight: FontWeight.w700,
                        size: 14,
                        color: kWhite,
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  AppText(
                    "${customerData.organizationName}",
                    weight: FontWeight.w700,
                    size: 24,
                    color: kWhite,
                  ),
                  Spacer(),
                  IntrinsicWidth(
                    child: Container(
                      height: 40,
                      padding:
                          EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        color: kIdBalanceIdDarker2,
                        boxShadow: _shadow,
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset(SvgAssets.balanceIcon),
                          SizedBox(width: 5),
                          Flexible(
                            child: AppText(
                              "Bal: $currency${customerData.walletBalance?.moneyFormat}",
                              size: 14,
                              weight: FontWeight.w600,
                              color: kWhite,
                              fontFamily: 'Geist',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  AppText("ID Issued by ${customerData.organizationName}",
                      size: 14, weight: FontWeight.w600, color: kWhite),
                  SizedBox(height: 2),
                  AppText("Added on ${customerData.formattedDate}",
                      size: 14, weight: FontWeight.w600, color: kWhite),
                ],
              ),
            ),
            Positioned(
              bottom: -10,
              right: -30,
              child: SvgPicture.asset(
                SvgAssets.customerCardIcon,
                color: kWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddNewDocumentCard extends StatefulWidget {
  const AddNewDocumentCard({super.key});

  @override
  State<AddNewDocumentCard> createState() => _AddNewDocumentCardState();
}

class _AddNewDocumentCardState extends State<AddNewDocumentCard> {
  late IdBloc _idBloc;

  @override
  void initState() {
    super.initState();
    _idBloc = context.read<IdBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310,
      height: 360,
      margin: EdgeInsets.only(top: 16, right: 12),
      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: kEmptyCardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: SizedBox(
          width: 120,
          child: TabButton(
            onTap: _showQrCodeScanner,
            height: 34,
            buttonType: ButtonType.outline,
            backgroundColor: kWhite,
            text: "Add ID Wallet",
            icon: SvgPicture.asset(
              SvgAssets.plusWhite,
              color: kContrastColor,
            ),
          ),
        ),
      ),
    );
  }

  _showQrCodeScanner() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return ScanToConnect();
      },
    );
  }

  _showIdDocuments() {
    showModalBottomSheet(
      context: context,
      elevation: 10,
      isScrollControlled: true,
      builder: (context) {
        return AddNewDocumentSheet();
      },
    );
  }
}
