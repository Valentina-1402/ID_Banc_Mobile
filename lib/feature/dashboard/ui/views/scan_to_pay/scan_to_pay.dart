// ignore_for_file: use_build_context_synchronously, prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_svg/svg.dart';
import 'package:id_banc_mobile/core/core.dart';
import 'package:id_banc_mobile/feature/documents/ui/views/customer/qr_pay/pay_with_qr.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class ScanToPayWithQrScreen extends StatefulWidget {
  const ScanToPayWithQrScreen({super.key});

  @override
  State<ScanToPayWithQrScreen> createState() => _ScanToPayWithQrScreenState();
}

class _ScanToPayWithQrScreenState extends State<ScanToPayWithQrScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 264,
            height: 264,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                width: 2,
                color: kBorderColor3,
              ),
            ),
            child: Center(
              child: Image.asset(ImageAssets.largeQr),
            ),
          ),
          SizedBox(height: 80),
          AppButton.elevated(
            onTap: _showQrCodeScanner,
            text: "Scan to Pay",
          ),
        ],
      ),
    );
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
}

class ScanToPay extends StatefulWidget {
  const ScanToPay({super.key});

  @override
  State<ScanToPay> createState() => _ScanToPayState();
}

class _ScanToPayState extends State<ScanToPay> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  Barcode? result;

  @override
  void reassemble() {
    super.reassemble();
    if (controller != null) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }

  bool isSheetShown = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.height <= 700;

    return Container(
      color: kContrastColor,
      height: MediaQuery.of(context).size.height * 1,
      child: Column(
        children: [
          SizedBox(height: 50),
          Padding(
            padding: EdgeInsets.only(right: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 20),
                AppText("Scan Qr Code",
                    size: 15, weight: FontWeight.w600, color: kWhite),
                SizedBox(
                  width: 24,
                  height: 24,
                  child: IconButton(
                    onPressed: () => app<AppNavigator>().pop(),
                    padding: EdgeInsets.zero,
                    icon: Icon(CupertinoIcons.clear, size: 22, color: kWhite),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 5,
            child: QRView(
              key: qrKey,
              onQRViewCreated: _onQRViewCreated,
              overlay: QrScannerOverlayShape(
                overlayColor: kContrastColor,
                borderColor: kPrimaryColor2,
                borderRadius: 10,
                borderLength: 30,
                borderWidth: 5,
                cutOutSize: 300,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      if (!isSheetShown) {
        setState(() {
          result = scanData;
          isSheetShown = true;
        });

        if (result != null) {
          List<String> parts = result!.code!.split(';');

          String eposTerminalId = parts[0];
          String eposSerialNumber = parts[1];
          String amount = parts[2];
          String discount = parts[3];

          print("$parts");

          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) {
              return PayWithQrSheet(
                amount: amount,
                eposSerialNumber: eposSerialNumber,
                eposTerminalId: eposTerminalId,
                discountAmount: discount,
              );
            },
          ).whenComplete(() {
            setState(() => isSheetShown = false);
          });
        }
      }
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
