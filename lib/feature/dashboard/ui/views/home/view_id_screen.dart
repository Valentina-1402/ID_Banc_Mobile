// ignore_for_file: prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:id_banc_mobile/core/dto/customer_card_response/customer_card_response.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_bloc.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_event.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/bloc/home_state.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/connect/connect_screen.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/widgets/id_grid_view.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/widgets/id_list_view.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/add_new_document_sheet.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer__id_details_sheet.dart';

class ViewIdScreen extends StatefulWidget {
  const ViewIdScreen({super.key});

  static const route = 'view_id_screen';

  @override
  State<ViewIdScreen> createState() => _ViewIdScreenState();
}

class _ViewIdScreenState extends State<ViewIdScreen> {
  final TextEditingController _searchController = TextEditingController();
  int? _selectedValue;
  bool _idSelected = false;

  late HomeBloc _homeBloc;
  late IdBloc _idBloc;

  late List<CustomerData> _customerCards;

  @override
  void initState() {
    _homeBloc = context.read<HomeBloc>();
    _customerCards = List.from(_homeBloc.state.customerCardResponse!.data!);

    _idBloc = context.read<IdBloc>();
    _fetchAvailableCards();
    _selectedValue = 2;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<DigitalGridItems> items = [
      DigitalGridItems(tag: DigitalIdType.customerId),
      DigitalGridItems(tag: DigitalIdType.residenceId),
      DigitalGridItems(tag: DigitalIdType.employeeId),
    ];

    List<MoreOptionModel> listItems = [
      MoreOptionModel(
        svgAsset: SvgAssets.customerIcon,
        subtitle: "Little App",
        title: "Customer ID",
        color: kIdBalanceId2,
      ),
      MoreOptionModel(
        svgAsset: SvgAssets.residenceIcon,
        title: "State Residency ID",
        subtitle: "Maple Wood Estate",
        color: kIdBalanceId3,
      ),
      MoreOptionModel(
        svgAsset: SvgAssets.employeeIcon,
        title: "Employee ID",
        subtitle: "Schoolable",
        color: kContrastColor,
      ),
    ];

    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: true,
        title: "My ID Document",
        action: [
          PopupMenuButton<int>(
            constraints: BoxConstraints(
              minWidth: 187,
              minHeight: 100,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: kBorderColor, width: 0.5),
            ),
            itemBuilder: (context) => [
              // PopupMenuItem(
              //   value: 1,
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       AppText(
              //         "Edit IDs",
              //         size: 14,
              //         weight: FontWeight.w600,
              //         color: _selectedValue == 1
              //             ? kVerificationColor
              //             : kContrastColor,
              //       ),
              //       SvgPicture.asset(
              //         SvgAssets.pencil,
              //         color: _selectedValue == 1 ? kVerificationColor : null,
              //       ),
              //     ],
              //   ),
              // ),
              // PopupMenuDivider(),
              PopupMenuItem(
                value: 2,
                child: Row(
                  children: [
                    SvgPicture.asset(
                      SvgAssets.listIcon,
                      color: _selectedValue == 2 ? kVerificationColor : null,
                    ),
                    SizedBox(width: 10),
                    AppText(
                      "View as List",
                      size: 14,
                      weight: FontWeight.w600,
                      color: _selectedValue == 2
                          ? kVerificationColor
                          : kIconTextColor,
                    ),
                    SizedBox(width: 70),
                    if (_selectedValue == 2)
                      Icon(Icons.check, color: kVerificationColor, size: 20),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 3,
                child: Row(
                  children: [
                    SvgPicture.asset(
                      SvgAssets.gridIcon,
                      color: _selectedValue == 3 ? kVerificationColor : null,
                    ),
                    SizedBox(width: 10),
                    AppText(
                      "View as Grid",
                      size: 14,
                      weight: FontWeight.w600,
                      color: _selectedValue == 3
                          ? kVerificationColor
                          : kIconTextColor,
                    ),
                    SizedBox(width: 70),
                    if (_selectedValue == 3)
                      Icon(Icons.check, color: kVerificationColor, size: 20),
                  ],
                ),
              ),
            ],
            offset: Offset(-10, 40),
            color: kWhite,
            elevation: 0,
            onSelected: (value) {
              HapticFeedback.mediumImpact();
              setState(() {
                _selectedValue = value;
                _idSelected = value == 1;
              });
            },
            icon: Icon(CupertinoIcons.ellipsis_circle, size: 22),
          )
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is FetchingAvailableCards) {
            MyApp.of(context)?.showLoaderOverlay("Fetching customer card...");
          }
          if (state is FetchedCardSuccessfully) {
            MyApp.of(context)?.hideLoaderOverLay();
          }
          if (state is FetchCardError) {
            MyApp.of(context)?.hideLoaderOverLay();
            app<MessageService>().showError(context, state.errMsg);
          }
        },
        builder: (context, state) {
          // final allCustomerCards = state.customerCardResponse?.data ?? [];
          return BlocConsumer<IdBloc, IdState>(
            listener: (context, state) {
              if (state is VerifyingOrganization) {
                MyApp.of(context)
                    ?.showLoaderOverlay("Verifying Organization...");
              }
              if (state is OrganizationVerifiedSuccessful) {
                MyApp.of(context)?.hideLoaderOverLay();
                showModalBottomSheet(
                  context: context,
                  elevation: 10,
                  isScrollControlled: true,
                  builder: (context) {
                    return CustomerIdDetailsScreen(
                      organizationInfoData: state.organizationInfoRes!.data,
                    );
                  },
                );
              }
              if (state is OrganizationVerificationError) {
                MyApp.of(context)?.hideLoaderOverLay();
                app<MessageService>().showError(context, state.errMsg);
              }
            },
            builder: (context, state) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 6, horizontal: 24),
                child: Column(children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SearchField(
                          searchController: _searchController,
                          hint: "Search IDs",
                          // focusNode: _searchFocusNode,
                          padding: EdgeInsets.only(top: 8),
                          onChange: (str) => _filterCards(str),
                        ),
                        if (_selectedValue == 2)
                          IdListViewWidget(items: _customerCards)
                        else if (_selectedValue == 3 || _idSelected)
                          IdGridItem(
                              items: _customerCards, showCircle: _idSelected),
                        Spacer(),
                        _idSelected
                            ? Padding(
                                padding: const EdgeInsets.only(
                                    bottom: 40.0, right: 30, left: 40),
                                child: AppButton.elevated(
                                  text: "Delete ID Document",
                                  weight: FontWeight.w600,
                                  backgroundColor: kDeleteColor,
                                  fontSize: 14,
                                  icon: SvgPicture.asset(SvgAssets.delete),
                                  onTap: () => {
                                    app<MessageService>()
                                        .showMsg(context, "1 Document deleted")
                                  },
                                ),
                              )
                            : Padding(
                                padding: const EdgeInsets.only(
                                    bottom: 40.0, right: 60, left: 60),
                                child: Button(
                                  title: "Add a new ID Wallet",
                                  asset: SvgAssets.plusDark,
                                  onTap: _showQrCodeScanner,
                                ),
                              )
                      ],
                    ),
                  ),
                ]),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _fetchAvailableCards() async {
    final homeBloc = context.read<HomeBloc>();
    homeBloc.add(FetchAvailableCustomerIds());
  }

  void _filterCards(String? str) {
    if (str?.isNotEmpty == true) {
      _customerCards =
          _homeBloc.state.customerCardResponse!.data!.where((cards) {
        return cards.cardPan.value.toLowerCase().contains(str!.toLowerCase());
      }).toList();
    } else {
      _customerCards = List.from(_homeBloc.state.customerCardResponse!.data!);
    }
    setState(() {});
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

  // _showIdDocuments() {
  //   showModalBottomSheet(
  //     context: context,
  //     elevation: 10,
  //     isScrollControlled: true,
  //     builder: (context) {
  //       return AddNewDocumentSheet();
  //     },
  //   );
  // }
}

List<BoxShadow> get _shadow {
  return [
    BoxShadow(
      color: kStrokeBorderColor,
      blurRadius: 16,
      offset: Offset(0, 2),
      spreadRadius: 0,
    )
  ];
}

class Button extends StatelessWidget {
  const Button({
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
        height: 54,
        // margin: EdgeInsets.only(top: 12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          boxShadow: _shadow,
          color: kWhite,
          border: Border.all(color: kBorderColor, width: 1.0),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(asset),
            SizedBox(width: 12.0),
            AppText(
              title,
              weight: FontWeight.w600,
              size: 14,
              color: kContrastColor,
            ),
            // Spacer(),
          ],
        ),
      ),
    );
  }
}
