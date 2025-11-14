// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/app.dart';
import 'package:id_banc_mobile/core/services/message_service.dart';
import 'package:id_banc_mobile/core/services/navigation_service.dart';
import 'package:id_banc_mobile/core/services/service_locator.dart';
import 'package:id_banc_mobile/core/utils/constants.dart';
import 'package:id_banc_mobile/core/widgets/app_button.dart';
import 'package:id_banc_mobile/core/widgets/custom_appbar.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_state.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/customer__id_details_sheet.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class CustomerQrCodeScreen extends StatefulWidget {
  const CustomerQrCodeScreen({super.key});

  static const route = 'customer_qr_code_screen';

  @override
  State<CustomerQrCodeScreen> createState() => _CustomerQrCodeScreenState();
}

class _CustomerQrCodeScreenState extends State<CustomerQrCodeScreen> {
  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  late IdBloc _idBloc;

  @override
  void initState() {
    super.initState();
    _idBloc = context.read<IdBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        hasLeading: false,
        title: "Scan Qr Code",
        bgColor: kContrastColor,
        titleColor: kWhite,
        action: [
          GestureDetector(
            child: SizedBox(
              width: 50,
              child: IconButton(
                onPressed: () => app<AppNavigator>().pop(),
                padding: EdgeInsets.zero,
                icon: Icon(CupertinoIcons.clear, size: 22, color: kWhite),
              ),
            ),
          )
        ],
      ),
      backgroundColor: kContrastColor,
      body: BlocConsumer<IdBloc, IdState>(
        listener: (context, state) {
          if (state is VerifyingOrganization) {
            MyApp.of(context)?.showLoaderOverlay("Verifying Organization...");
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
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 25, bottom: 5.0),
                  child: AppButton.elevated(
                    text: "Register Customer",
                    onTap: _didVerifyOrg,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _didVerifyOrg() {
    _idBloc.add(OrganizationCardScheme(cardNumber: "C1-1234561800"));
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
      print(barcodeScanRes);
      if (barcodeScanRes != '-1') {
        // _showCustomerIdDetails();
      }
    } on PlatformException {
      barcodeScanRes = 'Failed to get platform version.';
    }
    if (!mounted) return;

    setState(() => _scanBarcode = barcodeScanRes);
  }

  // void _showCustomerIdDetails() {
  //   showModalBottomSheet(
  //     context: context,
  //     elevation: 10,
  //     isScrollControlled: true,
  //     builder: (context) {
  //       return CustomerIdDetailsScreen();
  //     },
  //   );
  // }
}
