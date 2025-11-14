// ignore_for_file: use_build_context_synchronously, prefer_const_constructors

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:id_banc_mobile/core/utils/assets.dart';
import 'package:id_banc_mobile/feature/dashboard/ui/views/home.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_bloc.dart';
import 'package:id_banc_mobile/feature/documents/bloc/id_event.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

import '../../../../../core/core.dart';

class ConnectScreen extends StatefulWidget {
  const ConnectScreen({super.key});

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {

  late IdBloc _idBloc;

  @override
  void initState() {
    super.initState();
    _idBloc = context.read<IdBloc>();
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
            text: "Connect Card",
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
        return ScanToConnect();
      },
    );
  }
}

class ScanToConnect extends StatefulWidget {
  const ScanToConnect({super.key});

  @override
  State<ScanToConnect> createState() => _ScanToConnectState();
}

class _ScanToConnectState extends State<ScanToConnect> {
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

  late IdBloc _idBloc;

  @override
  void initState() {
    super.initState();
    _idBloc = context.read<IdBloc>();
  }

  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
      if (!_isProcessing) {
        setState(() {
          result = scanData;
          _isProcessing = true;
        });

        if (result != null) {
          String barcodeScanRes = result!.code!;
          _idBloc.add(OrganizationCardScheme(cardNumber: barcodeScanRes));
          setState(() {
            _isProcessing = false;
            // Navigator.pop(context);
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
